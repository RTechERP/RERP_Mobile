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
        rootItems: index.rootItems,
        nodeById: index.nodeById,
        totalProductCount: index.assignedProductCount,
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
  /// Các tham số tên cấp (zone / rack / aisle / floor / row) lấy từ cấp đang
  /// chọn trên cây — mỗi cấp đã mang sẵn tên các cấp cha của nó.
  Future<void> _reloadProducts(
    Emitter<ProductLookupSaleState> emit, {
    required int? locationId,
    required String keyword,
    required int productGroupId,
    required bool includeUnassigned,
  }) async {
    final item = locationId == null
        ? null
        : state.treeItemByLocationId[locationId];

    emit(
      state.copyWith(
        selectedLocationId: locationId,
        keyword: keyword,
        productGroupId: productGroupId,
        includeUnassigned: includeUnassigned,

        /// Chỉ bật cờ tải danh sách sản phẩm — KHÔNG đổi [status], để cây vị
        /// trí trong drawer giữ nguyên trạng thái mở / đóng thay vì bị thay
        /// bằng skeleton mỗi lần chọn node.
        isProductsLoading: true,
      ),
    );

    final res = await _repo.searchProducts(
      warehouseId: ProductLookupSaleState.warehouseId,
      productGroupId: productGroupId,
      zoneName: item?.zoneName ?? '',
      rackName: item?.rackName ?? '',
      aisleName: item?.aisleName ?? '',
      floorName: item?.floorName ?? '',
      rowName: item?.rowName ?? '',
      locationId: item?.locationId ?? 0,
      keyword: keyword,
      includeUnassigned: includeUnassigned,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ SaleWarehouseLocation search-products failed: $error');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          isProductsLoading: false,
          message: error.getErrorMessage,
        ),
      );
      return;
    }

    final products = res.fold((_) => const <SaleProduct>[], (v) => v);

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        isProductsLoading: false,
        products: products,
        visibleItems: products,
      ),
    );
  }
}

/// Cấu trúc dẫn xuất tính sẵn từ dữ liệu gốc.
///
/// Gom cây vị trí và map tra cứu vào 1 lần duy nhất để widget không phải
/// tính lại ở mỗi lần rebuild.
class _LocationIndex {
  const _LocationIndex({required this.rootItems, required this.nodeById});

  /// Các cấp gốc của cây sơ đồ vị trí.
  final List<SaleLocationTreeItem> rootItems;

  /// Map `nodeId` → node gốc từ API.
  final Map<int, SaleLocationNode> nodeById;

  /// Tổng số sản phẩm đã gán vị trí = tổng `ProductCount` của mọi vị trí.
  int get assignedProductCount => _sumCount(rootItems);

  /// Cộng dồn số sản phẩm của một nhánh (gồm cả các cấp con).
  static int _sumCount(List<SaleLocationTreeItem> items) {
    var total = 0;
    for (final item in items) {
      total += (item.productCount ?? 0) + _sumCount(item.children);
    }
    return total;
  }

  /// Dựng cấu trúc tra cứu từ dữ liệu gốc.
  ///
  /// Cây được dựng theo các cấp trong [SaleLocationNode.pathParts]
  /// (`DỰ ÁN > Dãy 1 > Tầng 1 > Kệ A1 > A1.1`) chứ không theo `ParentID`:
  /// API trả danh sách phẳng, mỗi node đã mang đủ tên các cấp của nó.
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

    /// ===== Dựng cây theo đường dẫn =====
    ///
    /// Mỗi node được thêm bằng cách đi lần lượt qua các cấp đường dẫn của nó:
    /// cấp nào chưa có thì tạo mới, đã có thì đi tiếp xuống nhánh con.
    final rootMap = <String, _TreeBuilder>{};

    for (final node in nodes) {
      final parts = node.pathParts;
      if (parts.isEmpty) continue;

      var siblings = rootMap;
      for (var depth = 0; depth < parts.length; depth++) {
        final builder = siblings.putIfAbsent(
          parts[depth],
          () => _TreeBuilder(
            label: depth == 0 ? 'Kho ${parts[depth]}' : parts[depth],
            depth: depth,
            pathParts: parts.sublist(0, depth + 1),
            zoneName: parts[0],

            /// Cấp sâu nhất mà node này đại diện cũng phải được đưa vào
            /// tham số lọc, nên dùng `>=` theo vị trí của từng cấp trong
            /// đường dẫn: 0 khu vực, 1 dãy, 2 tầng, 3 hàng / kệ.
            aisleName: depth >= 1 ? parts[1] : '',
            floorName: depth >= 2 ? parts[2] : '',
            rowName: depth >= 3 ? parts[3] : '',
          ),
        );

        /// Node lá mang id vị trí để lọc sản phẩm theo đúng vị trí đó, và
        /// cộng dồn `ProductCount` vì API có thể trả nhiều bản ghi cho cùng
        /// một đường dẫn (khác ID nhưng trùng `FullPathText`).
        if (depth == parts.length - 1) {
          /// Cộng dồn đúng giá trị API trả về; bản ghi không trả
          /// `ProductCount` thì không cộng gì thay vì coi là 0.
          final count = node.productCount;
          if (count != null) {
            builder.productCount = (builder.productCount ?? 0) + count;
          }

          /// Nhiều bản ghi trùng đường dẫn nhưng chỉ một bản ghi thật sự
          /// chứa sản phẩm → giữ id của bản ghi có `ProductCount` lớn nhất,
          /// nếu không bấm vào cấp đó sẽ ra danh sách rỗng.
          final id = node.id;
          final best = count ?? 0;
          if (id != null &&
              (builder.locationId == null ||
                  best > (builder.maxProductCount ?? -1))) {
            builder.locationId = id;
            builder.maxProductCount = best;
          }
        }

        siblings = builder.children;
      }
    }

    return _LocationIndex(rootItems: _buildItems(rootMap), nodeById: nodeById);
  }

  /// Chuyển cây builder sang danh sách item bất biến, sắp theo thứ tự tự
  /// nhiên của nhãn (`D2` trước `D10`).
  static List<SaleLocationTreeItem> _buildItems(
    Map<String, _TreeBuilder> builders,
  ) {
    final items = [
      for (final builder in builders.values)
        SaleLocationTreeItem(
          key: builder.pathParts.join(' > '),
          label: builder.label,
          depth: builder.depth,
          pathParts: List.unmodifiable(builder.pathParts),
          zoneName: builder.zoneName,
          aisleName: builder.aisleName,
          floorName: builder.floorName,
          rowName: builder.rowName,
          locationId: builder.locationId,
          productCount: builder.productCount,
          children: _buildItems(builder.children),
        ),
    ];
    items.sort((a, b) => compareNatural(a.label, b.label));
    return List.unmodifiable(items);
  }

  /// So sánh chuỗi theo thứ tự tự nhiên: cụm chữ số so như số, còn lại so
  /// như chữ.
  ///
  /// Nhờ vậy `D2` đứng trước `D10` thay vì bị xếp theo ký tự
  /// (`D1, D10, D11, D2`).
  static int compareNatural(String a, String b) {
    var i = 0;
    var j = 0;
    while (i < a.length && j < b.length) {
      final ca = a.codeUnitAt(i);
      final cb = b.codeUnitAt(j);
      final isDigitA = ca >= 0x30 && ca <= 0x39;
      final isDigitB = cb >= 0x30 && cb <= 0x39;

      if (isDigitA && isDigitB) {
        var endA = i;
        while (endA < a.length &&
            a.codeUnitAt(endA) >= 0x30 &&
            a.codeUnitAt(endA) <= 0x39) {
          endA++;
        }
        var endB = j;
        while (endB < b.length &&
            b.codeUnitAt(endB) >= 0x30 &&
            b.codeUnitAt(endB) <= 0x39) {
          endB++;
        }

        /// Bỏ số 0 vô nghĩa ở đầu để `01` và `1` bằng nhau.
        var startA = i;
        while (startA < endA - 1 && a.codeUnitAt(startA) == 0x30) {
          startA++;
        }
        var startB = j;
        while (startB < endB - 1 && b.codeUnitAt(startB) == 0x30) {
          startB++;
        }

        final lenA = endA - startA;
        final lenB = endB - startB;
        if (lenA != lenB) return lenA - lenB;

        final cmp = a
            .substring(startA, endA)
            .compareTo(b.substring(startB, endB));
        if (cmp != 0) return cmp;

        i = endA;
        j = endB;
        continue;
      }

      if (ca != cb) return ca - cb;
      i++;
      j++;
    }
    return (a.length - i) - (b.length - j);
  }
}

/// Cấu trúc tạm để dựng cây: mỗi cấp giữ nhánh con trong map theo tên.
class _TreeBuilder {
  _TreeBuilder({
    required this.label,
    required this.depth,
    required this.pathParts,
    this.zoneName = '',
    this.aisleName = '',
    this.floorName = '',
    this.rowName = '',
  });

  /// Tên hiển thị của cấp.
  final String label;

  /// Cấp thụt lề (0 = gốc).
  final int depth;

  /// Các cấp đường dẫn từ gốc tới cấp này.
  final List<String> pathParts;

  /// Tên khu vực.
  final String zoneName;

  /// Tên dãy.
  final String aisleName;

  /// Tên tầng.
  final String floorName;

  /// Tên hàng / pallet.
  final String rowName;

  /// Id vị trí nếu là node lá.
  int? locationId;

  /// Tổng số sản phẩm tại vị trí này theo `ProductCount` của API (null khi
  /// chưa bản ghi nào trả giá trị).
  int? productCount;

  /// `ProductCount` lớn nhất trong các bản ghi trùng đường dẫn đã gặp.
  ///
  /// Dùng để chọn [locationId] trỏ tới bản ghi thật sự chứa sản phẩm.
  int? maxProductCount;

  /// Nhánh con, key là tên cấp con.
  final Map<String, _TreeBuilder> children = {};
}
