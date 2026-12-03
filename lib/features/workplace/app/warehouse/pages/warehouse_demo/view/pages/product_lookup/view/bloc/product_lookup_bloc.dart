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

/// Bloc quản lý màn tra cứu sản phẩm theo vị trí kho demo.
///
/// Tải cây kệ / giá / vị trí cùng toàn bộ sản phẩm trong kho, rồi lọc cục
/// bộ theo bộ lọc đang chọn (vị trí + từ khoá) để cây vị trí luôn hiển thị
/// đúng số lượng sản phẩm ở từng cấp.
@injectable
class ProductLookupBloc extends BaseBloc<ProductLookupEvent, ProductLookupState> {
  final ProductLookupRepo _repo;
  final LogUtils _log;

  ProductLookupBloc(this._repo, this._log)
    : super(ProductLookupState.init()) {
    on<ProductLookupEvent>((event, emit) async {
      await event.when(
        fetch: () async => _onFetch(emit),
        search: (keyword) async => _onSearch(emit, keyword: keyword),
        applyLocationFilter: (rackId, shelfId, locationId, onlyUnassigned) async =>
            _onApplyLocationFilter(
              emit,
              rackId: rackId,
              shelfId: shelfId,
              locationId: locationId,
              onlyUnassigned: onlyUnassigned,
            ),
        applyFilter: (rackId, shelfId, locationId, keyword) async =>
            _onApplyFilter(
              emit,
              rackId: rackId,
              shelfId: shelfId,
              locationId: locationId,
              keyword: keyword,
            ),
      );
    });
  }

  /// Tải cây vị trí + toàn bộ sản phẩm trong kho.
  ///
  /// 3 API được gọi song song để không cộng dồn độ trễ mạng.
  Future<void> _onFetch(Emitter<ProductLookupState> emit) async {
    emit(state.copyWith(status: BaseStateStatus.loading));

    const warehouseId = ProductLookupState.warehouseId;
    const warehouseType = ProductLookupState.warehouseType;

    final (rackRes, locationRes, productRes) = await (
      _repo.getRackShelves(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
      _repo.getAllLocations(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
      _repo.searchProductsByLocation(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
    ).wait;

    final rackError = rackRes.fold((err) => err, (_) => null);
    final locationError = locationRes.fold((err) => err, (_) => null);
    final productError = productRes.fold((err) => err, (_) => null);

    if (rackError != null || locationError != null || productError != null) {
      final err = rackError ?? locationError ?? productError!;
      _log.logE('❌ getProductLocation data failed: $err');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: err.getErrorMessage,
        ),
      );
      return;
    }

    final racks = rackRes.fold((_) => const <ProductLookupRackShelf>[], (v) => v);
    final locations =
        locationRes.fold((_) => const <ProductLookupLocation>[], (v) => v);
    final products =
        productRes.fold((_) => const <ProductLookupItem>[], (v) => v);

    _log.logI(
      '✅ getProductLocation success - racks: ${racks.length}, '
      'locations: ${locations.length}, products: ${products.length}',
    );

    final index = _LookupIndex.build(racks, locations, products);

    final visible = _filterItems(
      products: products,
      searchIndex: index.searchIndex,
      keyword: state.keyword,
      unassignedLocationIds: index.unassignedLocationIds,
      selectedRackId: state.selectedRackId,
      selectedShelfId: state.selectedShelfId,
      selectedLocationId: state.selectedLocationId,
      onlyUnassigned: state.onlyUnassigned,
    );

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        rackShelves: racks,
        locations: locations,
        allProducts: products,
        totalProductCount: products.length,
        rackList: index.rackList,
        shelfList: index.shelfList,
        locationList: index.locationList,
        unassignedLocationList: index.unassignedLocations,
        unassignedLocationIdSet: index.unassignedLocationIds,
        shelvesByRack: index.shelvesByRack,
        locationsByShelf: index.locationsByShelf,
        rackById: index.rackById,
        shelfById: index.shelfById,
        locationById: index.locationById,
        productSearchIndex: index.searchIndex,
        locationCounts: index.locationCounts,
        rackCounts: index.rackCounts,
        shelfCounts: index.shelfCounts,
        unassignedProductCount: index.unassignedProductCount,
        unassignedLocationCount: index.unassignedLocations.length,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Lưu từ khoá rồi lọc lại danh sách hiển thị.
  void _onSearch(
    Emitter<ProductLookupState> emit, {
    required String keyword,
  }) {
    final trimmed = keyword.trim();
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: trimmed,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: state.selectedRackId,
      selectedShelfId: state.selectedShelfId,
      selectedLocationId: state.selectedLocationId,
      onlyUnassigned: state.onlyUnassigned,
    );

    emit(
      state.copyWith(
        keyword: trimmed,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Áp dụng bộ lọc vị trí đã chọn trong drawer (Kệ → Giá → Vị trí).
  ///
  /// Giá trì `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  void _onApplyLocationFilter(
    Emitter<ProductLookupState> emit, {
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required bool onlyUnassigned,
  }) {
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: state.keyword,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: rackId,
      selectedShelfId: shelfId,
      selectedLocationId: locationId,
      onlyUnassigned: onlyUnassigned,
    );

    emit(
      state.copyWith(
        selectedRackId: rackId,
        selectedShelfId: shelfId,
        selectedLocationId: locationId,
        onlyUnassigned: onlyUnassigned,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Áp dụng bộ lọc từ bottom sheet (Kệ / Giá / Vị trí / từ khoá).
  ///
  /// Từ khoá được áp dụng độc lập với sơ đồ vị trí.
  void _onApplyFilter(
    Emitter<ProductLookupState> emit, {
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required String keyword,
  }) {
    final trimmed = keyword.trim();
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: trimmed,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: rackId,
      selectedShelfId: shelfId,
      selectedLocationId: locationId,
      onlyUnassigned: false,
    );

    emit(
      state.copyWith(
        selectedRackId: rackId,
        selectedShelfId: shelfId,
        selectedLocationId: locationId,
        onlyUnassigned: false,
        keyword: trimmed,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Đếm số mã QR khác nhau trong 1 danh sách sản phẩm.
  ///
  /// Dùng cho list header để biết tổng số mã QR đang hiển thị.
  static int _countDistinctQr(List<ProductLookupItem> items) {
    final ids = <int>{};
    for (final item in items) {
      final qrCodeId = item.productRtcQrCodeId;
      if (qrCodeId != null) ids.add(qrCodeId);
    }
    return ids.length;
  }

  /// Lọc danh sách sản phẩm theo bộ lọc vị trí + từ khoá.
  ///
  /// Từ khoá khớp theo index đã dựng sẵn nên chỉ cần 1 lần duyệt, không
  /// gọi `toLowerCase` lặp lại trên từng sản phẩm mỗi lần gõ.
  List<ProductLookupItem> _filterItems({
    required List<ProductLookupItem> products,
    required List<String> searchIndex,
    required String keyword,
    required Set<int> unassignedLocationIds,
    required int? selectedRackId,
    required int? selectedShelfId,
    required int? selectedLocationId,
    required bool onlyUnassigned,
  }) {
    final searchKeyword = keyword.toLowerCase().trim();
    final result = <ProductLookupItem>[];

    for (var i = 0; i < products.length; i++) {
      final product = products[i];

      if (onlyUnassigned) {
        if (!isProductUnassigned(product, unassignedLocationIds)) continue;
      } else if (selectedLocationId != null) {
        if (product.locationId != selectedLocationId) continue;
      } else if (selectedShelfId != null) {
        if (product.assignedShelfId != selectedShelfId) continue;
      } else if (selectedRackId != null) {
        if (product.assignedRackId != selectedRackId) continue;
      }

      if (searchKeyword.isNotEmpty &&
          !searchIndex[i].contains(searchKeyword)) {
        continue;
      }

      result.add(product);
    }

    return result;
  }
}

/// Toàn bộ cấu trúc dẫn xuất tính sẵn từ dữ liệu gốc.
///
/// Gom danh sách đã lọc, map tra cứu, index tìm kiếm và bộ đếm badge vào
/// 1 lần duy nhất để widget không phải tính lại ở mỗi lần rebuild.
class _LookupIndex {
  const _LookupIndex({
    required this.rackList,
    required this.shelfList,
    required this.locationList,
    required this.unassignedLocations,
    required this.unassignedLocationIds,
    required this.shelvesByRack,
    required this.locationsByShelf,
    required this.rackById,
    required this.shelfById,
    required this.locationById,
    required this.searchIndex,
    required this.locationCounts,
    required this.rackCounts,
    required this.shelfCounts,
    required this.unassignedProductCount,
  });

  /// Danh sách kệ (cấp 1).
  final List<ProductLookupRackShelf> rackList;

  /// Toàn bộ giá để đồ (cấp 2).
  final List<ProductLookupRackShelf> shelfList;

  /// Toàn bộ vị trí (cấp 3).
  final List<ProductLookupLocation> locationList;

  /// Các vị trí chưa được gán giá để đồ nào.
  final List<ProductLookupLocation> unassignedLocations;

  /// Tập id vị trí chưa gán giá.
  final Set<int> unassignedLocationIds;

  /// Map `rackId` → danh sách giá con.
  final Map<int, List<ProductLookupRackShelf>> shelvesByRack;

  /// Map `shelfId` → danh sách vị trí.
  final Map<int, List<ProductLookupLocation>> locationsByShelf;

  /// Map `rackId` → bản ghi kệ.
  final Map<int, ProductLookupRackShelf> rackById;

  /// Map `shelfId` → bản ghi giá.
  final Map<int, ProductLookupRackShelf> shelfById;

  /// Map `locationId` → bản ghi vị trí.
  final Map<int, ProductLookupLocation> locationById;

  /// Index tìm kiếm đã lowercase, căn theo vị trí với danh sách sản phẩm.
  final List<String> searchIndex;

  /// Map `locationId` → số sản phẩm.
  final Map<int, int> locationCounts;

  /// Map `rackId` → số sản phẩm.
  final Map<int, int> rackCounts;

  /// Map `shelfId` → số sản phẩm.
  final Map<int, int> shelfCounts;

  /// Số sản phẩm chưa được gán vị trí.
  final int unassignedProductCount;

  /// Dựng toàn bộ index từ dữ liệu gốc.
  factory _LookupIndex.build(
    List<ProductLookupRackShelf> racks,
    List<ProductLookupLocation> locations,
    List<ProductLookupItem> products,
  ) {
    /// ===== Lọc bản ghi bị xoá =====
    final rackList = racks.where((e) => e.isRack && !e.deleted).toList();
    final shelfList = racks.where((e) => e.isShelf && !e.deleted).toList();
    final locationList = locations.where((e) => !e.deleted).toList();
    final unassignedLocations = locationList
        .where((e) => e.isShelfUnassigned)
        .toList();

    /// ===== Map tra cứu O(1) =====
    final rackById = <int, ProductLookupRackShelf>{};
    for (final rack in rackList) {
      final id = rack.id;
      if (id != null) rackById[id] = rack;
    }

    final shelfById = <int, ProductLookupRackShelf>{};
    for (final shelf in shelfList) {
      final id = shelf.id;
      if (id != null) shelfById[id] = shelf;
    }

    final locationById = <int, ProductLookupLocation>{};
    for (final location in locationList) {
      final id = location.id;
      if (id != null) locationById[id] = location;
    }

    /// ===== Index phân cấp: kệ → giá, giá → vị trí =====
    final shelvesByRack = <int, List<ProductLookupRackShelf>>{};
    for (final shelf in shelfList) {
      final parentId = shelf.parentId;
      if (parentId == null || parentId <= 0) continue;
      shelvesByRack.putIfAbsent(parentId, () => []).add(shelf);
    }

    final locationsByShelf = <int, List<ProductLookupLocation>>{};
    for (final location in locationList) {
      final shelfId = location.shelfId;
      if (shelfId == null || shelfId <= 0) continue;
      locationsByShelf.putIfAbsent(shelfId, () => []).add(location);
    }

    /// ===== Tập id vị trí chưa gán giá =====
    final unassignedLocationIds = <int>{};
    for (final location in unassignedLocations) {
      final id = location.id;
      if (id != null) unassignedLocationIds.add(id);
    }

    /// ===== Bộ đếm badge =====
    final locationCounts = <int, int>{};
    final rackCounts = <int, int>{};
    final shelfCounts = <int, int>{};
    var unassignedProductCount = 0;

    for (final product in products) {
      final locationId = product.locationId;
      if (locationId != null) {
        locationCounts[locationId] = (locationCounts[locationId] ?? 0) + 1;
      }

      final rackId = product.assignedRackId;
      if (rackId != null) {
        rackCounts[rackId] = (rackCounts[rackId] ?? 0) + 1;
      }

      final shelfId = product.assignedShelfId;
      if (shelfId != null) {
        shelfCounts[shelfId] = (shelfCounts[shelfId] ?? 0) + 1;
      }

      if (isProductUnassigned(product, unassignedLocationIds)) {
        unassignedProductCount++;
      }
    }

    /// ===== Index tìm kiếm =====
    final searchIndex = List<String>.generate(
      products.length,
      (i) => _buildSearchKey(products[i]),
      growable: false,
    );

    return _LookupIndex(
      rackList: rackList,
      shelfList: shelfList,
      locationList: locationList,
      unassignedLocations: unassignedLocations,
      unassignedLocationIds: unassignedLocationIds,
      shelvesByRack: shelvesByRack,
      locationsByShelf: locationsByShelf,
      rackById: rackById,
      shelfById: shelfById,
      locationById: locationById,
      searchIndex: searchIndex,
      locationCounts: locationCounts,
      rackCounts: rackCounts,
      shelfCounts: shelfCounts,
      unassignedProductCount: unassignedProductCount,
    );
  }

  /// Ghép các trường có thể tìm của 1 sản phẩm thành 1 chuỗi lowercase.
  ///
  /// Các trường nối bằng ký tự phân cách `\u0000` để không khớp chéo giữa
  /// 2 trường (vd. tìm "A1" không được ra "XA12").
  static String _buildSearchKey(ProductLookupItem product) {
    final buffer = StringBuffer();
    void add(String? value) {
      final text = (value ?? '').trim().toLowerCase();
      if (text.isEmpty) return;
      buffer.write(text);
      buffer.write('\u0000');
    }

    add(product.productCode);
    add(product.productCodeRtc);
    add(product.productName);
    add(product.productQrCode);
    add(product.serialNumber);
    add(product.partNumber);
    add(product.locationCode);
    add(product.locationName);
    return buffer.toString();
  }
}
