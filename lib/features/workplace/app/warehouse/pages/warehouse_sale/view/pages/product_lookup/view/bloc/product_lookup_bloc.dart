import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/logger/index.dart';

import '../../data/datasource/models/product_lookup_model.dart';
import '../../data/repository/product_lookup_repo.dart';

part 'product_lookup_event.dart';
part 'product_lookup_state.dart';
part 'product_lookup_bloc.freezed.dart';
part 'product_lookup_bloc.g.dart';

/// Bloc quản lý màn tra cứu sản phẩm theo sơ đồ vị trí kho sale.
///
/// Tải sơ đồ vị trí (cây khu vực → kệ / dãy → tầng → hàng → vị trí) cùng danh
/// sách sản phẩm trong kho, rồi lọc sản phẩm theo node vị trí đang chọn, nhóm
/// sản phẩm, từ khoá và cờ "bao gồm chưa gán vị trí".
@injectable
class ProductLookupSaleBloc
    extends BaseBloc<ProductLookupSaleEvent, ProductLookupSaleState> {
  final ProductLookupSaleRepo _repo;
  final LogUtils _log;

  ProductLookupSaleBloc(this._repo, this._log)
    : super(ProductLookupSaleState.init()) {
    on<ProductLookupSaleEvent>((event, emit) async {
      await event.when(
        fetch: (resetFilter) async => _onFetch(emit, resetFilter: resetFilter),
        selectLocation: (locationId) async =>
            _onSelectLocation(emit, locationId: locationId),
        applyFilter:
            (locationId, productGroupId, keyword, includeUnassigned) async =>
                _onApplyFilter(
                  emit,
                  locationId: locationId,
                  productGroupId: productGroupId,
                  keyword: keyword,
                  includeUnassigned: includeUnassigned,
                ),
        search: (keyword) async => _onSearch(emit, keyword: keyword),
        toggleIncludeUnassigned: () async => _onToggleIncludeUnassigned(emit),
        scanQr: (code) async => _onScanQr(emit, code: code),
        clearScanMessage: () async => _onClearScanMessage(emit),
        clearDrawerSearch: () async => _onClearDrawerSearch(emit),
      );
    });
  }

  /// Tải sơ đồ vị trí + danh sách sản phẩm trong kho.
  ///
  /// Hai API được gọi song song để không cộng dồn độ trễ mạng.
  ///
  /// [resetFilter] = true → xoá bộ lọc cũ khi vào lại màn từ menu chức năng.
  Future<void> _onFetch(
    Emitter<ProductLookupSaleState> emit, {
    bool resetFilter = false,
  }) async {
    if (resetFilter) {
      emit(
        state.copyWith(
          selectedLocationId: null,
          productGroupId: 0,
          keyword: '',
          includeUnassigned: false,
          scannedLocationId: null,
          isScanning: false,
          scanMessage: null,
        ),
      );
    }

    emit(state.copyWith(status: BaseStateStatus.loading));

    const warehouseId = ProductLookupSaleState.warehouseId;

    final (locationRes, productRes) = await (
      _repo.getLocations(warehouseId: warehouseId),
      _repo.searchProducts(
        warehouseId: warehouseId,
        includeUnassigned: state.includeUnassigned,
        keyword: state.keyword,
      ),
    ).wait;

    final locationError = locationRes.fold((err) => err, (_) => null);
    final productError = productRes.fold((err) => err, (_) => null);

    if (locationError != null || productError != null) {
      final err = locationError ?? productError!;
      _log.logE('❌ SaleWarehouseLocation data failed: $err');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: err.getErrorMessage,
        ),
      );
      return;
    }

    final locations = locationRes.fold(
      (_) => const <SaleLocationNode>[],
      (v) => v,
    );
    final products = productRes.fold((_) => const <SaleProduct>[], (v) => v);

    _log.logI(
      '✅ SaleWarehouseLocation success - locations: ${locations.length}, '
      'products: ${products.length}',
    );

    final index = _LocationIndex.build(locations, products);

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        locations: locations,
        products: products,
        rootNodes: index.rootNodes,
        childrenByParent: index.childrenByParent,
        nodeById: index.nodeById,
        productCountByLocation: index.productCountByLocation,
        totalProductCount: products.length,
        visibleItems: products,
      ),
    );
  }

  /// Chọn 1 node vị trí trên cây → tải lại sản phẩm thuộc phạm vi node đó.
  Future<void> _onSelectLocation(
    Emitter<ProductLookupSaleState> emit, {
    required int? locationId,
  }) async {
    await _reloadProducts(
      emit,
      locationId: locationId,
      keyword: state.keyword,
      productGroupId: state.productGroupId,
      includeUnassigned: state.includeUnassigned,
    );
  }

  /// Áp dụng bộ lọc từ bottom sheet.
  Future<void> _onApplyFilter(
    Emitter<ProductLookupSaleState> emit, {
    required int? locationId,
    required int productGroupId,
    required String keyword,
    required bool includeUnassigned,
  }) async {
    await _reloadProducts(
      emit,
      locationId: locationId,
      keyword: keyword.trim(),
      productGroupId: productGroupId,
      includeUnassigned: includeUnassigned,
    );
  }

  /// Lọc theo từ khoá (mã / tên SP, mã mới, hãng...).
  Future<void> _onSearch(
    Emitter<ProductLookupSaleState> emit, {
    required String keyword,
  }) async {
    await _reloadProducts(
      emit,
      locationId: state.selectedLocationId,
      keyword: keyword.trim(),
      productGroupId: state.productGroupId,
      includeUnassigned: state.includeUnassigned,
    );
  }

  /// Bật / tắt việc lấy cả sản phẩm chưa gán vị trí.
  Future<void> _onToggleIncludeUnassigned(
    Emitter<ProductLookupSaleState> emit,
  ) async {
    await _reloadProducts(
      emit,
      locationId: state.selectedLocationId,
      keyword: state.keyword,
      productGroupId: state.productGroupId,
      includeUnassigned: !state.includeUnassigned,
    );
  }

  /// Gọi lại API sản phẩm theo bộ lọc mới rồi cập nhật state.
  ///
  /// Các tham số tên cấp (zone / rack / aisle / floor / row) được suy ra từ
  /// node vị trí đang chọn bằng cách đi ngược lên gốc cây.
  Future<void> _reloadProducts(
    Emitter<ProductLookupSaleState> emit, {
    required int? locationId,
    required String keyword,
    required int productGroupId,
    required bool includeUnassigned,
  }) async {
    final node = locationId == null ? null : state.nodeById[locationId];
    final names = _locationNamesOf(node);

    emit(
      state.copyWith(
        selectedLocationId: locationId,
        keyword: keyword,
        productGroupId: productGroupId,
        includeUnassigned: includeUnassigned,
        status: BaseStateStatus.loading,
      ),
    );

    final res = await _repo.searchProducts(
      warehouseId: ProductLookupSaleState.warehouseId,
      productGroupId: productGroupId,
      zoneName: names.zoneName,
      rackName: names.rackName,
      aisleName: names.aisleName,
      floorName: names.floorName,
      rowName: names.rowName,
      locationId: node?.isAssignable == true ? (node?.id ?? 0) : 0,
      keyword: keyword,
      includeUnassigned: includeUnassigned,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ SaleWarehouseLocation search-products failed: $error');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ),
      );
      return;
    }

    final products = res.fold((_) => const <SaleProduct>[], (v) => v);

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        products: products,
        visibleItems: products,
      ),
    );
  }

  /// Gom tên các cấp từ node vị trí ngược lên gốc cây.
  ///
  /// Mỗi cấp lấy giá trị đầu tiên không rỗng gặp được trên đường đi lên, nên
  /// chọn node ở cấp sâu vẫn lọc đúng cả các cấp cha.
  _LocationNames _locationNamesOf(SaleLocationNode? node) {
    if (node == null) return const _LocationNames();

    String zoneName = '';
    String rackName = '';
    String aisleName = '';
    String floorName = '';
    String rowName = '';

    var current = node;
    final visited = <int>{};
    while (true) {
      zoneName = zoneName.isEmpty
          ? (current.zoneName ?? '').trim()
          : zoneName;
      rackName = rackName.isEmpty
          ? (current.rackName ?? '').trim()
          : rackName;
      aisleName = aisleName.isEmpty
          ? (current.aisleName ?? '').trim()
          : aisleName;
      floorName = floorName.isEmpty
          ? (current.floorName ?? '').trim()
          : floorName;
      rowName = rowName.isEmpty ? (current.rowName ?? '').trim() : rowName;

      final parentId = current.parentId ?? 0;
      if (parentId <= 0 || !visited.add(parentId)) break;

      final parent = state.nodeById[parentId];
      if (parent == null) break;
      current = parent;
    }

    return _LocationNames(
      zoneName: zoneName,
      rackName: rackName,
      aisleName: aisleName,
      floorName: floorName,
      rowName: rowName,
    );
  }

  /// Quét mã QR / mã vị trí → chọn node vị trí khớp đầu tiên.
  ///
  /// Tìm theo mã vị trí, tên, đường dẫn đầy đủ rồi tới mã gốc của node.
  Future<void> _onScanQr(
    Emitter<ProductLookupSaleState> emit, {
    required String code,
  }) async {
    final scanned = code.trim();
    if (scanned.isEmpty) return;

    if (state.status != BaseStateStatus.success) {
      emit(
        state.copyWith(scanMessage: 'Dữ liệu kho đang tải, vui lòng thử lại sau'),
      );
      return;
    }

    emit(state.copyWith(isScanning: true, scanMessage: null));

    final key = scanned.toLowerCase();
    SaleLocationNode? matched;
    for (final node in state.locations) {
      final code = (node.locationCode ?? '').trim().toLowerCase();
      if (code.isNotEmpty && code == key) {
        matched = node;
        break;
      }
    }

    /// Không khớp mã chính xác → thử khớp "chuỗi chứa" trên mọi trường tìm.
    if (matched == null) {
      for (final node in state.locations) {
        if (!node.searchText.contains(key)) continue;
        matched = node;
        break;
      }
    }

    if (matched == null) {
      emit(
        state.copyWith(
          isScanning: false,
          scanMessage: 'Không tìm thấy vị trí với mã "$scanned"',
        ),
      );
      return;
    }

    final locationId = matched.id;
    emit(state.copyWith(isScanning: false, scannedLocationId: locationId));

    if (locationId == null) return;
    await _onSelectLocation(emit, locationId: locationId);
  }

  /// Xoá thông báo kết quả quét sau khi UI đã hiển thị.
  void _onClearScanMessage(Emitter<ProductLookupSaleState> emit) {
    emit(state.copyWith(scanMessage: null));
  }

  /// Xoá mã đã điền vào ô tìm kiếm của drawer sau khi drawer áp dụng xong.
  void _onClearDrawerSearch(Emitter<ProductLookupSaleState> emit) {
    emit(state.copyWith(drawerSearchKeyword: null));
  }
}

/// Tên các cấp vị trí suy ra từ node đang chọn.
class _LocationNames {
  const _LocationNames({
    this.zoneName = '',
    this.rackName = '',
    this.aisleName = '',
    this.floorName = '',
    this.rowName = '',
  });

  final String zoneName;
  final String rackName;
  final String aisleName;
  final String floorName;
  final String rowName;
}

/// Cấu trúc dẫn xuất tính sẵn từ dữ liệu gốc.
///
/// Gom cây vị trí, map tra cứu và bộ đếm sản phẩm theo vị trí vào 1 lần duy
/// nhất để widget không phải tính lại ở mỗi lần rebuild.
class _LocationIndex {
  const _LocationIndex({
    required this.rootNodes,
    required this.childrenByParent,
    required this.nodeById,
    required this.productCountByLocation,
  });

  /// Các node gốc của cây (không có cha hoặc cha không nằm trong dữ liệu).
  final List<SaleLocationNode> rootNodes;

  /// Map `parentId` → danh sách node con (đã sắp theo [stt]).
  final Map<int, List<SaleLocationNode>> childrenByParent;

  /// Map `nodeId` → node (tra cứu O(1)).
  final Map<int, SaleLocationNode> nodeById;

  /// Map `locationId` → số sản phẩm đang nằm tại vị trí đó.
  final Map<int, int> productCountByLocation;

  /// Dựng cấu trúc tra cứu từ dữ liệu gốc.
  factory _LocationIndex.build(
    List<SaleLocationNode> locations,
    List<SaleProduct> products,
  ) {
    /// ===== Lọc bản ghi bị xoá =====
    final nodes = locations.where((e) => !e.deleted).toList(growable: false);

    final nodeById = <int, SaleLocationNode>{};
    for (final node in nodes) {
      final id = node.id;
      if (id != null) nodeById[id] = node;
    }

    /// ===== Dựng quan hệ cha - con =====
    final childrenByParent = <int, List<SaleLocationNode>>{};
    final rootNodes = <SaleLocationNode>[];
    for (final node in nodes) {
      final parentId = node.parentId ?? 0;
      if (parentId <= 0 || !nodeById.containsKey(parentId)) {
        rootNodes.add(node);
        continue;
      }
      childrenByParent.putIfAbsent(parentId, () => []).add(node);
    }

    /// Sắp theo `STT` để cây hiển thị đúng thứ tự trong kho.
    int byStt(SaleLocationNode a, SaleLocationNode b) =>
        (a.stt ?? 0).compareTo(b.stt ?? 0);
    rootNodes.sort(byStt);
    for (final children in childrenByParent.values) {
      children.sort(byStt);
    }

    /// ===== Đếm sản phẩm theo vị trí =====
    final productCountByLocation = <int, int>{};
    for (final product in products) {
      final locationId = product.assignedLocationId;
      if (locationId == null) continue;
      productCountByLocation[locationId] =
          (productCountByLocation[locationId] ?? 0) + 1;
    }

    return _LocationIndex(
      rootNodes: rootNodes,
      childrenByParent: childrenByParent,
      nodeById: nodeById,
      productCountByLocation: productCountByLocation,
    );
  }
}
