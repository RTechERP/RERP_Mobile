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
        setWarehouse: (warehouseId) async =>
            _onSetWarehouse(emit, warehouseId: warehouseId),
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
        loadAssignInventories: () async => _onLoadAssignInventories(emit),
        searchAssignInventories: (keyword) async =>
            _onSearchAssignInventories(emit, keyword: keyword),
        selectAssignProductGroup: (productGroupId) async =>
            _onSelectAssignProductGroup(emit, productGroupId: productGroupId),
        toggleAssignInventory: (inventoryId) async =>
            _onToggleAssignInventory(emit, inventoryId: inventoryId),
        selectAllAssignInventories: () async =>
            _onSelectAllAssignInventories(emit),
        clearAllAssignInventories: () async =>
            _onClearAllAssignInventories(emit),
        toggleAssignLocation: (locationId) async =>
            _onToggleAssignLocation(emit, locationId: locationId),
        selectAssignStockFilter: (filter) async =>
            _onSelectAssignStockFilter(emit, filter: filter),
        setAssignQuantities: (quantities) async =>
            _onSetAssignQuantities(emit, quantities: quantities),
        scanAssignProductCode: (code) async =>
            _onScanAssignProductCode(emit, code: code),
        confirmAssign: () async => _onConfirmAssign(emit),
        clearAssignMessage: () async => _onClearAssignMessage(emit),
      );
    });
  }

  /// Đặt kho đang thao tác theo khu vực đã chọn từ menu.
  ///
  /// Dữ liệu của kho trước bị xoá ngay để không hiển thị nhầm vị trí / sản
  /// phẩm của kho khác trong lúc chờ tải kho mới; không gọi API ở đây.
  void _onSetWarehouse(
    Emitter<ProductLookupSaleState> emit, {
    required int warehouseId,
  }) {
    if (state.warehouseId == warehouseId) return;
    _log.logI('🏬 Đổi kho tra cứu sale → warehouseID: $warehouseId');

    emit(ProductLookupSaleState.init().copyWith(warehouseId: warehouseId));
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

    final warehouseId = state.warehouseId;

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

    /// Đang lọc theo 1 vị trí: dữ liệu vừa tải lại có thể đã đổi (vd. chuyển
    /// vị trí xong quay về màn tra cứu) nên phải tải lại sản phẩm đúng theo vị
    /// trí đó thay vì để danh sách toàn kho lệch với node đang chọn ở drawer.
    ///
    /// Vị trí không còn trên cây (đã xoá / đổi đường dẫn) thì bỏ lọc luôn để
    /// drawer không còn giữ lựa chọn cũ.
    final selectedId = state.selectedLocationId;
    if (selectedId == null) return;

    if (!state.treeItemByLocationId.containsKey(selectedId)) {
      emit(state.copyWith(selectedLocationId: null));
      return;
    }

    await _reloadProducts(
      emit,
      locationId: selectedId,
      keyword: state.keyword,
      productGroupId: state.productGroupId,
      includeUnassigned: state.includeUnassigned,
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
      warehouseId: state.warehouseId,
      productGroupId: productGroupId,

      /// Tên cấp lấy đúng loại tham số của node đang chọn: `Pallet 1` là
      /// `rowName`, không phải `aisleName`. Gán theo độ sâu như trước làm
      /// server lọc sai cấp và trả về rỗng.
      zoneName: item?.levelValue(SaleLocationLevelKind.zone) ?? '',
      rackName: item?.levelValue(SaleLocationLevelKind.rack) ?? '',
      aisleName: item?.levelValue(SaleLocationLevelKind.aisle) ?? '',
      floorName: item?.levelValue(SaleLocationLevelKind.floor) ?? '',
      rowName: item?.levelValue(SaleLocationLevelKind.row) ?? '',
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

  /// Tải danh sách sản phẩm tồn để chọn khi chuyển đổi vị trí.
  ///
  /// Lấy theo kho của khu vực đang chọn từ menu; chưa lọc vị trí thì dùng kho
  /// mặc định của màn tra cứu.
  ///
  /// Bloc là singleton dùng chung với màn tra cứu, nên dữ liệu và lựa chọn của
  /// lần chuyển đổi trước vẫn còn trong state. Chúng được xoá ngay khi bắt đầu
  /// tải để màn không hiện thoáng qua danh sách / tag cũ cho tới khi API trả
  /// về dữ liệu mới.
  Future<void> _onLoadAssignInventories(
    Emitter<ProductLookupSaleState> emit,
  ) async {
    emit(
      state.copyWith(
        isAssignInventoriesLoading: true,
        assignInventories: const [],
        assignInventoryById: const {},
        assignSearchIndex: const [],
        assignProductGroupOptions: const {},
        assignVisibleInventories: const [],
        assignKeyword: '',
        assignProductGroupId: null,
        assignStockFilter: SaleAssignStockFilter.all,
        assignQuantities: const {},
        selectedAssignInventoryIds: const {},
        selectedAssignLocationIds: const {},
        assignVisibleSelectedCount: 0,
        assignMessage: null,
        isAssignSuccess: false,
        assignScanMessage: null,
        assignScanMessageIsError: false,
        assignScannedInventoryId: null,
      ),
    );

    final res = await _repo.getInventoriesForAssign(
      warehouseId: state.warehouseId,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ get-inventories-for-assign failed: $error');
      emit(
        state.copyWith(
          isAssignInventoriesLoading: false,
          message: error.getErrorMessage,
        ),
      );
      return;
    }

    final items = res.fold((_) => const <SaleAssignInventory>[], (v) => v);

    _log.logI('✅ get-inventories-for-assign success - items: ${items.length}');

    /// Nhóm sản phẩm dựng 1 lần từ chính dữ liệu vừa tải: dùng cho dải chip
    /// lọc, không gọi thêm API. Nhóm không có id (API thiếu trường) bị bỏ qua.
    final groupOptions = <int, String>{};
    for (final item in items) {
      final id = item.productGroupId;
      if (id == null) continue;
      final name = (item.productGroupName ?? '').trim();
      groupOptions[id] = name.isEmpty
          ? ProductLookupSaleState.unknownProductGroupLabel
          : name;
    }

    emit(
      state.copyWith(
        assignInventories: items,
        assignInventoryById: {
          for (final item in items)
            if (item.inventoryId != null) item.inventoryId!: item,
        },
        assignSearchIndex: [for (final item in items) item.searchText],
        // Nhóm sản phẩm dựng từ chính dữ liệu vừa tải và lọc về "tất cả".
        assignProductGroupOptions: _sortedGroupOptions(groupOptions),
        assignVisibleInventories: items,
        isAssignInventoriesLoading: false,
      ),
    );
  }

  /// Đưa các dòng đã chọn lên đầu danh sách đang hiển thị.
  ///
  /// Giữ nguyên thứ tự tương đối trong từng nhóm đã chọn / chưa chọn (ổn
  /// định): chưa có dòng nào được chọn, đã chọn hết, hoặc danh sách đã
  /// đúng thứ tự chọn-trước thì trả nguyên danh sách cũ.
  static List<SaleAssignInventory> _selectedFirst(
    List<SaleAssignInventory> visible,
    Set<int> selected,
  ) {
    if (selected.isEmpty || visible.isEmpty) return visible;

    var seenUnselected = false;
    var needsReorder = false;
    for (final item in visible) {
      final id = item.inventoryId;
      final isSelected = id != null && selected.contains(id);
      if (!isSelected) {
        seenUnselected = true;
      } else if (seenUnselected) {
        needsReorder = true;
        break;
      }
    }
    if (!needsReorder) return visible;

    return [
      for (final item in visible)
        if (item.inventoryId != null && selected.contains(item.inventoryId))
          item,
      for (final item in visible)
        if (item.inventoryId == null || !selected.contains(item.inventoryId))
          item,
    ];
  }

  /// Đếm số dòng đã chọn trong danh sách đang hiển thị.
  ///
  /// Tính 1 lần mỗi khi lựa chọn hoặc bộ lọc thay đổi, thay vì để widget đếm
  /// lại trên toàn bộ danh sách ở mỗi lần rebuild.
  static int _visibleSelectedCount(
    List<SaleAssignInventory> visible,
    Set<int> selected,
  ) {
    var count = 0;
    for (final item in visible) {
      final id = item.inventoryId;
      if (id != null && selected.contains(id)) count++;
    }
    return count;
  }

  /// Lọc danh sách sản phẩm tồn theo từ khoá (mã / tên SP, mã mới, ô lưu...).
  ///
  /// Kho có thể vài chục nghìn dòng nên chuỗi tìm kiếm đã được chuẩn hoá sẵn
  /// 1 lần lúc tải ([ProductLookupSaleState.assignSearchIndex]); ở đây chỉ so
  /// khớp chuỗi con và dựng lại danh sách hiển thị.
  void _onSearchAssignInventories(
    Emitter<ProductLookupSaleState> emit, {
    required String keyword,
  }) {
    _applyAssignFilter(
      emit,
      keyword: keyword.trim().toLowerCase(),
      productGroupId: state.assignProductGroupId,
      stockFilter: state.assignStockFilter,
    );
  }

  /// Lọc theo có tồn / không tồn (lọc cục bộ, không tải lại API).
  void _onSelectAssignStockFilter(
    Emitter<ProductLookupSaleState> emit, {
    required SaleAssignStockFilter filter,
  }) {
    if (state.assignStockFilter == filter) return;
    _applyAssignFilter(
      emit,
      keyword: state.assignKeyword,
      productGroupId: state.assignProductGroupId,
      stockFilter: filter,
    );
  }

  /// Chọn nhóm sản phẩm để lọc danh sách tồn (null = hiện tất cả nhóm).
  ///
  /// Không gọi API: mỗi dòng đã mang sẵn `ProductGroupID` từ lần tải, chỉ lọc
  /// lại và dùng chung bộ lọc với từ khoá.
  void _onSelectAssignProductGroup(
    Emitter<ProductLookupSaleState> emit, {
    required int? productGroupId,
  }) {
    if (state.assignProductGroupId == productGroupId) return;
    _applyAssignFilter(
      emit,
      keyword: state.assignKeyword,
      productGroupId: productGroupId,
      stockFilter: state.assignStockFilter,
    );
  }

  /// Áp dụng đồng thời bộ lọc từ khoá và bộ lọc nhóm sản phẩm lên danh sách.
  ///
  /// Duyệt danh sách 1 lần cho cả 2 điều kiện thay vì lọc nhiều lượt; chuỗi so
  /// khớp dùng lại [ProductLookupSaleState.assignSearchIndex] đã chuẩn hoá sẵn.
  void _applyAssignFilter(
    Emitter<ProductLookupSaleState> emit, {
    required String keyword,
    required int? productGroupId,
    required SaleAssignStockFilter stockFilter,
  }) {
    final items = state.assignInventories;

    bool matchesStock(SaleAssignInventory item) => switch (stockFilter) {
      SaleAssignStockFilter.all => true,
      SaleAssignStockFilter.inStock => item.hasStock,
      SaleAssignStockFilter.outOfStock => !item.hasStock,
    };

    final List<SaleAssignInventory> matched;
    if (keyword.isEmpty &&
        productGroupId == null &&
        stockFilter == SaleAssignStockFilter.all) {
      matched = items;
    } else {
      final searchIndex = state.assignSearchIndex;
      matched = <SaleAssignInventory>[];
      for (var i = 0; i < items.length; i++) {
        if (productGroupId != null &&
            items[i].productGroupId != productGroupId) {
          continue;
        }
        if (!matchesStock(items[i])) continue;
        if (keyword.isNotEmpty &&
            (i >= searchIndex.length || !searchIndex[i].contains(keyword))) {
          continue;
        }
        matched.add(items[i]);
      }
    }

    // Sản phẩm đã chọn luôn nằm đầu danh sách hiển thị, kể cả khi đổi bộ lọc.
    final ordered = _selectedFirst(matched, state.selectedAssignInventoryIds);

    emit(
      state.copyWith(
        assignKeyword: keyword,
        assignProductGroupId: productGroupId,
        assignStockFilter: stockFilter,
        assignVisibleInventories: ordered,
        assignVisibleSelectedCount: _visibleSelectedCount(
          ordered,
          state.selectedAssignInventoryIds,
        ),
      ),
    );
  }

  /// Các nhóm sản phẩm sắp theo tên tự nhiên (`D2` trước `D10`).
  ///
  /// Giữ nguyên id làm khoá để lọc theo id, chỉ sắp lại thứ tự hiển thị của
  /// chip.
  static Map<int, String> _sortedGroupOptions(Map<int, String> options) {
    final entries = options.entries.toList()
      ..sort((a, b) => _LocationIndex.compareNatural(a.value, b.value));
    return Map.unmodifiable({for (final e in entries) e.key: e.value});
  }

  /// Chọn / bỏ chọn 1 sản phẩm tồn theo `InventoryID`.
  void _onToggleAssignInventory(
    Emitter<ProductLookupSaleState> emit, {
    required int inventoryId,
  }) {
    final selected = Set<int>.from(state.selectedAssignInventoryIds);
    if (!selected.remove(inventoryId)) selected.add(inventoryId);

    // Sản phẩm vừa chọn được đẩy lên đầu danh sách hiển thị.
    final reordered = _selectedFirst(state.assignVisibleInventories, selected);

    emit(
      state.copyWith(
        assignVisibleInventories: reordered,
        selectedAssignInventoryIds: selected,
        assignQuantities: _pruneAssignQuantities(
          inventoryIds: selected,
          locationIds: state.selectedAssignLocationIds,
        ),
        assignVisibleSelectedCount: _visibleSelectedCount(reordered, selected),
        assignMessage: null,
      ),
    );
  }

  /// Chọn tất cả sản phẩm tồn trong danh sách đang hiển thị.
  ///
  /// Chỉ áp dụng cho danh sách đã lọc để "chọn tất cả" không kéo theo vài chục
  /// nghìn dòng ngoài tầm nhìn.
  void _onSelectAllAssignInventories(Emitter<ProductLookupSaleState> emit) {
    final selected = Set<int>.from(state.selectedAssignInventoryIds);
    for (final item in state.assignVisibleInventories) {
      final id = item.inventoryId;
      if (id != null) selected.add(id);
    }

    emit(
      state.copyWith(
        selectedAssignInventoryIds: selected,
        assignVisibleSelectedCount: _visibleSelectedCount(
          state.assignVisibleInventories,
          selected,
        ),
        assignMessage: null,
      ),
    );
  }

  /// Bỏ chọn toàn bộ sản phẩm tồn đã chọn.
  ///
  /// Xoá cả các dòng đã chọn nhưng đang bị bộ lọc che khuất: nếu chỉ xoá các
  /// dòng đang hiển thị thì lựa chọn từ bộ lọc trước vẫn nằm lại và bị gửi lên
  /// trong payload dù người dùng không còn thấy.
  void _onClearAllAssignInventories(Emitter<ProductLookupSaleState> emit) {
    emit(
      state.copyWith(
        selectedAssignInventoryIds: const {},
        assignQuantities: const {},
        assignVisibleSelectedCount: 0,
        assignMessage: null,
      ),
    );
  }

  /// Chọn / bỏ chọn 1 vị trí đích.
  void _onToggleAssignLocation(
    Emitter<ProductLookupSaleState> emit, {
    required int locationId,
  }) {
    final selected = Set<int>.from(state.selectedAssignLocationIds);
    if (!selected.remove(locationId)) selected.add(locationId);

    emit(
      state.copyWith(
        selectedAssignLocationIds: selected,
        assignQuantities: _pruneAssignQuantities(
          inventoryIds: state.selectedAssignInventoryIds,
          locationIds: selected,
        ),
        assignMessage: null,
      ),
    );
  }

  /// Quét mã sản phẩm (`ProductNewCode`) để chọn nhanh ở bước chuyển đổi.
  ///
  /// Mã từ camera (mobile) hay trigger PDA đều đi qua đây. Tìm khớp chính
  /// xác trong toàn bộ danh sách tồn đã tải (không phụ thuộc bộ lọc hiện
  /// tại) và chọn luôn các dòng khớp. Sản phẩm vừa quét được phân loại theo
  /// tồn: còn tồn (`TotalQuantityLast > 0`) thì chuyển bộ lọc sang Có tồn,
  /// hết tồn thì chuyển sang Không tồn (khớp nhiều dòng lẫn lộn thì giữ
  /// Tất cả). Các dòng khớp được đẩy lên đầu danh sách, phần còn lại giữ
  /// nguyên thứ tự theo từ khoá/nhóm đang lọc — không clear danh sách.
  void _onScanAssignProductCode(
    Emitter<ProductLookupSaleState> emit, {
    required String code,
  }) {
    final scanned = code.replaceAll(RegExp(r'[\r\n\t]'), '').trim();
    if (scanned.isEmpty) return;

    if (state.isAssignInventoriesLoading || state.assignInventories.isEmpty) {
      emit(
        state.copyWith(
          assignScanMessage: 'Dữ liệu sản phẩm đang tải, vui lòng thử lại sau',
          assignScanMessageIsError: true,
          assignScanRequestId: state.assignScanRequestId + 1,
        ),
      );
      return;
    }

    final matched = [
      for (final item in state.assignInventories)
        if (saleAssignInventoryMatchesCode(item, scanned)) item,
    ];

    if (matched.isEmpty) {
      emit(
        state.copyWith(
          assignScanMessage:
              'Mã "$scanned" không khớp sản phẩm nào trong danh sách',
          assignScanMessageIsError: true,
          assignScanRequestId: state.assignScanRequestId + 1,
        ),
      );
      return;
    }

    final selected = Set<int>.from(state.selectedAssignInventoryIds);
    for (final item in matched) {
      final id = item.inventoryId;
      if (id != null) selected.add(id);
    }

    // Phân chia có tồn / không tồn cho sản phẩm vừa quét: toàn bộ dòng
    // khớp còn tồn -> lọc Có tồn, toàn bộ hết tồn -> lọc Không tồn, lẫn
    // lộn cả hai -> giữ Tất cả.
    final matchedInStock = matched.where((e) => e.hasStock).length;
    final matchedOutOfStock = matched.length - matchedInStock;
    final scanStockFilter = matchedOutOfStock == 0
        ? SaleAssignStockFilter.inStock
        : matchedInStock == 0
        ? SaleAssignStockFilter.outOfStock
        : SaleAssignStockFilter.all;
    final stockLabel = scanStockFilter == SaleAssignStockFilter.inStock
        ? 'Có tồn'
        : scanStockFilter == SaleAssignStockFilter.outOfStock
        ? 'Không tồn'
        : 'Có tồn: $matchedInStock, Không tồn: $matchedOutOfStock';

    // Dựng lại danh sách đang hiển thị theo từ khoá + nhóm hiện tại và bộ
    // lọc tồn của sản phẩm vừa quét, rồi đẩy các dòng khớp lên đầu; phần
    // còn lại giữ nguyên thứ tự, không bị clear đi. Dòng khớp bị từ
    // khoá/nhóm hiện tại che khuất vẫn được đưa lên đầu để thấy ngay.
    final filteredVisible = <SaleAssignInventory>[];
    final searchIndex = state.assignSearchIndex;
    for (var i = 0; i < state.assignInventories.length; i++) {
      final item = state.assignInventories[i];
      if (state.assignProductGroupId != null &&
          item.productGroupId != state.assignProductGroupId) {
        continue;
      }
      if (scanStockFilter == SaleAssignStockFilter.inStock && !item.hasStock) {
        continue;
      }
      if (scanStockFilter == SaleAssignStockFilter.outOfStock &&
          item.hasStock) {
        continue;
      }
      if (state.assignKeyword.isNotEmpty &&
          (i >= searchIndex.length ||
              !searchIndex[i].contains(state.assignKeyword))) {
        continue;
      }
      filteredVisible.add(item);
    }

    final matchedIds = {
      for (final item in matched)
        if (item.inventoryId != null) item.inventoryId!,
    };
    // Sản phẩm vừa quét lên đầu tiên, tiếp theo là các sản phẩm đã chọn
    // trước đó, cuối cùng là các dòng chưa chọn giữ nguyên thứ tự.
    final rest = [
      for (final item in filteredVisible)
        if (!matchedIds.contains(item.inventoryId)) item,
    ];
    final reorderedVisible = <SaleAssignInventory>[
      ...matched,
      ..._selectedFirst(rest, selected),
    ];

    emit(
      state.copyWith(
        assignStockFilter: scanStockFilter,
        assignVisibleInventories: reorderedVisible,
        selectedAssignInventoryIds: selected,
        assignQuantities: _pruneAssignQuantities(
          inventoryIds: selected,
          locationIds: state.selectedAssignLocationIds,
        ),
        assignVisibleSelectedCount: _visibleSelectedCount(
          reorderedVisible,
          selected,
        ),
        assignMessage: null,
        assignScanMessage:
            'Đã chọn ${matched.length} sản phẩm ($stockLabel) với mã "$scanned"',
        assignScanMessageIsError: false,
        assignScannedInventoryId: matched.first.inventoryId,
        assignScanRequestId: state.assignScanRequestId + 1,
      ),
    );
  }

  /// Lưu phân bổ số lượng thủ kho nhập từ sheet.
  ///
  /// Chỉ giữ các cặp còn thuộc sản phẩm đang chọn × vị trí đang chọn để
  /// payload không mang số lượng của lựa chọn cũ.
  void _onSetAssignQuantities(
    Emitter<ProductLookupSaleState> emit, {
    required Map<String, double> quantities,
  }) {
    emit(
      state.copyWith(
        assignQuantities: _pruneAssignQuantities(
          inventoryIds: state.selectedAssignInventoryIds,
          locationIds: state.selectedAssignLocationIds,
          source: quantities,
        ),
        assignMessage: null,
      ),
    );
  }

  /// Lọc map phân bổ về đúng các cặp sản phẩm đang chọn × vị trí đang chọn.
  Map<String, double> _pruneAssignQuantities({
    required Set<int> inventoryIds,
    required Set<int> locationIds,
    Map<String, double>? source,
  }) {
    final quantities = source ?? state.assignQuantities;
    if (quantities.isEmpty) return quantities;
    return {
      for (final entry in quantities.entries)
        if (_isLiveAllocationKey(entry.key, inventoryIds, locationIds))
          entry.key: entry.value,
    };
  }

  static bool _isLiveAllocationKey(
    String key,
    Set<int> inventoryIds,
    Set<int> locationIds,
  ) {
    final sep = key.indexOf('|');
    if (sep <= 0) return false;
    final inventoryId = int.tryParse(key.substring(0, sep));
    final locationId = int.tryParse(key.substring(sep + 1));
    return inventoryId != null &&
        locationId != null &&
        inventoryIds.contains(inventoryId) &&
        locationIds.contains(locationId);
  }

  /// Xác nhận chuyển các sản phẩm tồn đã chọn sang vị trí đích đã chọn.
  ///
  /// Gọi API `assign-product-locations` với:
  /// - `inventoryIDs`: id các bản ghi tồn đang chọn.
  /// - `locationIDs`: id các vị trí đích đã chọn.
  Future<void> _onConfirmAssign(Emitter<ProductLookupSaleState> emit) async {
    if (!state.hasSelectedAssignInventory) {
      emit(
        state.copyWith(
          assignMessage: 'Vui lòng chọn sản phẩm cần chuyển',
          isAssignSuccess: false,
        ),
      );
      return;
    }

    if (!state.hasSelectedAssignLocation) {
      emit(
        state.copyWith(
          assignMessage: 'Vui lòng chọn ít nhất một vị trí đích',
          isAssignSuccess: false,
        ),
      );
      return;
    }

    if (state.hasIncompleteAllocations) {
      final item = state.incompleteAllocationInventories.first;
      emit(
        state.copyWith(
          assignMessage:
              'Cần nhập phân bổ số lượng cho "${item.productName ?? item.productCode ?? ''}" '
              'tại ${state.selectedAssignLocationIds.length} vị trí: '
              'tổng phải đúng bằng số tồn ${item.totalQuantityLast ?? 0}',
          isAssignSuccess: false,
        ),
      );
      return;
    }

    emit(state.copyWith(isAssignSubmitting: true, assignMessage: null));

    // MD mục 4.5/4.6: lấy tồn hiện tại tại từng vị trí cũ để prefill phân bổ
    // (ô cũ giữ LocationQty, phần còn lại vào ô mới). Lỗi ở bước này không
    // chặn gán vị trí — khi đó chỉ không gửi locationQuantities.
    final effectiveLocationIds = state.selectedAssignLocationIds.toList(
      growable: false,
    );
    final locationQuantities = await _buildAssignLocationQuantities(
      effectiveLocationIds,
    );

    final res = await _repo.assignProductLocations(
      warehouseId: state.warehouseId,
      inventoryIds: state.assignableInventoryIds,

      /// Id sản phẩm sale của đúng các dòng tồn đang chọn (bỏ null / trùng).
      productSaleIds: state.selectedAssignProductSaleIds,

      locationIds: effectiveLocationIds,

      /// Luôn thay thế vị trí cũ bằng vị trí mới.
      replaceExisting: true,

      /// Phân bổ tồn đầu kỳ theo từng vị trí (MD mục 4.6).
      locationQuantities: locationQuantities,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ assign-product-locations failed: $error');
      emit(
        state.copyWith(
          isAssignSubmitting: false,
          assignMessage: error.getErrorMessage,
          isAssignSuccess: false,
        ),
      );
      return;
    }

    final result = res.fold((_) => const SaleAssignResult(), (v) => v);
    _log.logI(
      '✅ assign-product-locations success - products: '
      '${result.updatedProductCount}, locations: ${result.locationCount}',
    );

    /// Thành công → xoá lựa chọn và tải lại dữ liệu kho để màn tra cứu
    /// hiển thị vị trí mới ngay khi quay lại.
    emit(
      state.copyWith(
        isAssignSubmitting: false,
        selectedAssignInventoryIds: const {},
        selectedAssignLocationIds: const {},
        assignQuantities: const {},
        assignVisibleSelectedCount: 0,
        assignMessage:
            'Đã chuyển ${result.updatedProductCount ?? 0} sản phẩm tới '
            '${result.locationCount ?? 0} vị trí',
        isAssignSuccess: true,
      ),
    );

    await _onFetch(emit);
  }

  /// Dựng `locationQuantities` cho các dòng tồn đang chọn (MD mục 4.6).
  ///
  /// Mỗi dòng tồn gọi `get-product-locations` lấy `LocationQty` các ô cũ;
  /// 1 ô hiệu lực thì toàn bộ tồn vào ô đó, nhiều ô thì ô cũ giữ số cũ và
  /// phần còn lại vào ô mới đầu tiên chưa có số. Lỗi tải thì trả null để
  /// vẫn gán được vị trí theo payload cũ.
  Future<List<SaleAssignLocationQuantity>?> _buildAssignLocationQuantities(
    List<int> effectiveLocationIds,
  ) async {
    try {
      final quantities = <SaleAssignLocationQuantity>[];
      for (final item in state.selectedAssignInventories) {
        // Đã nhập đủ phân bổ thủ kho cho mọi vị trí: gửi đúng số đã nhập,
        // không phụ thuộc `TotalQuantityLast` (cùng nguyên nhân như kiểm
        // kê — hai nguồn tồn lệch nhau mà vẫn dựa vào `hasStock` để quyết
        // định đường đi thì số phân bổ bị bỏ qua, API nhận toàn
        // `quantity = 0` và `LocationQty` trên server không lên).
        // Ngoài ra, sản phẩm còn tồn với từ 2 vị trí cũng dùng số đã nhập —
        // bloc đã chặn confirm khi thiếu/lệch tổng nên mọi cặp đều có số.
        final manualInventoryId = item.inventoryId;
        final hasManualQuantities =
            manualInventoryId != null &&
            effectiveLocationIds.isNotEmpty &&
            effectiveLocationIds.every(
              (locationId) => state.assignQuantities.containsKey(
                ProductLookupSaleState.assignQuantityKey(
                  manualInventoryId,
                  locationId,
                ),
              ),
            );
        if (hasManualQuantities || state.requiresManualAllocation(item)) {
          final inventoryId = item.inventoryId;
          if (inventoryId == null) continue;
          for (final locationId in effectiveLocationIds) {
            quantities.add(
              SaleAssignLocationQuantity(
                inventoryId: item.inventoryId,
                productSaleId: item.productSaleId,
                locationId: locationId,
                quantity:
                    state
                        .assignQuantities[ProductLookupSaleState.assignQuantityKey(
                      inventoryId,
                      locationId,
                    )] ??
                    0,
              ),
            );
          }
          continue;
        }
        final existing = <int, double>{};
        final locationsRes = await _repo.getProductLocations(
          warehouseId: state.warehouseId,
          productSaleId: item.productSaleId,
          inventoryId: item.inventoryId,
        );
        locationsRes.fold((_) {}, (links) {
          for (final link in links) {
            final id = link.locationId;
            final qty = link.locationQty;
            if (id != null && id > 0 && qty != null) existing[id] = qty;
          }
        });
        quantities.addAll(
          buildSaleAssignLocationQuantities(
            inventoryId: item.inventoryId,
            productSaleId: item.productSaleId,
            totalQuantity: item.totalQuantityLast,
            effectiveLocationIds: effectiveLocationIds,
            existingQuantities: existing,
          ),
        );
      }
      return quantities.isEmpty ? null : quantities;
    } catch (_) {
      return null;
    }
  }

  /// Số lượng gợi ý ban đầu cho sheet phân bổ (prefill).
  ///
  /// Ưu tiên số thủ kho đã nhập trước đó; cặp chưa nhập thì suy từ
  /// `LocationQty` cũ bằng [buildSaleAssignLocationQuantities] (ô cũ giữ số
  /// cũ, phần còn lại vào ô mới đầu tiên). Lỗi tải 1 dòng không chặn các
  /// dòng còn lại — sheet vẫn cho nhập tay từ 0.
  ///
  /// [orderedLocationIds] là thứ tự vị trí trên UI để phần còn lại rơi vào
  /// ô mới đầu tiên đúng như người dùng nhìn thấy.
  Future<Map<String, double>> loadAssignQuantityPrefill(
    List<int> orderedLocationIds,
  ) async {
    final result = <String, double>{...state.assignQuantities};
    for (final item in state.selectedAssignInventories) {
      if (!state.requiresManualAllocation(item)) continue;
      final inventoryId = item.inventoryId;
      if (inventoryId == null) continue;
      final allEntered = orderedLocationIds.every(
        (id) => result.containsKey(
          ProductLookupSaleState.assignQuantityKey(inventoryId, id),
        ),
      );
      if (allEntered) continue;

      final existing = <int, double>{};
      try {
        final locationsRes = await _repo.getProductLocations(
          warehouseId: state.warehouseId,
          productSaleId: item.productSaleId,
          inventoryId: item.inventoryId,
        );
        locationsRes.fold((_) {}, (links) {
          for (final link in links) {
            final id = link.locationId;
            final qty = link.locationQty;
            if (id != null && id > 0 && qty != null) existing[id] = qty;
          }
        });
      } catch (_) {
        // Không lấy được số cũ thì dưới đây vẫn dựng mặc định từ số tồn.
      }

      for (final q in buildSaleAssignLocationQuantities(
        inventoryId: item.inventoryId,
        productSaleId: item.productSaleId,
        totalQuantity: item.totalQuantityLast,
        effectiveLocationIds: orderedLocationIds,
        existingQuantities: existing,
      )) {
        final key = ProductLookupSaleState.assignQuantityKey(
          inventoryId,
          q.locationId,
        );
        // Không ghi đè số thủ kho đã nhập; ô gợi ý bằng 0 khi chưa nhập
        // trước đó thì bỏ qua để sheet hiện ô trống (hint '0' mờ) thay vì
        // chữ '0' sẵn khiến gõ thêm '3' thành '03'.
        if (result.containsKey(key)) continue;
        if (q.quantity == 0) continue;
        result[key] = q.quantity;
      }
    }
    return result;
  }

  /// Xoá thông báo của bước chuyển đổi.
  void _onClearAssignMessage(Emitter<ProductLookupSaleState> emit) {
    emit(state.copyWith(assignMessage: null));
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
        final segment = parts[depth];

        /// Gom không phân biệt hoa / thường (và khoảng trắng thừa): API trả
        /// cùng một cấp với nhiều kiểu viết (`Kho Dự Án` / `KHO DỰ ÁN`,
        /// `Pallet 3` / `pallet 3`) → nếu khoá theo chuỗi gốc sẽ tách thành
        /// nhiều nhánh trùng tên nằm rải rác trên cây. Nhãn hiển thị giữ
        /// nguyên kiểu viết gặp đầu tiên.
        final groupKey = segment.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
        final builder = siblings.putIfAbsent(
          groupKey,
          () => _TreeBuilder(
            label: depth == 0 ? 'Kho $segment' : segment,
            depth: depth,
            pathParts: parts.sublist(0, depth + 1),
          ),
        );

        /// Xác định cấp này là loại tham số nào bằng cách đối chiếu tên đoạn
        /// với các trường cấp mà bản ghi trả về (vd. `Pallet 1` khớp
        /// `RowName` → gửi `rowName`, không phải `aisleName`). Chỉ cấp gốc
        /// mới mặc định là khu vực khi không khớp được.
        final kind = _levelKindOf(node, segment, depth);
        if (kind != null) {
          builder.addLevel(SaleLocationLevel(kind: kind, value: segment));
        }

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

  /// Xác định 1 đoạn đường dẫn là cấp nào trong các tham số lọc của API.
  ///
  /// So tên đoạn với từng trường cấp của bản ghi (`ZoneName`, `RackName`,
  /// `AisleName`, `FloorName`, `RowName`, `BinName`). Nhờ vậy `Pallet 1` ra
  /// `rowName` dù nó đứng thứ 2 trong `FullPathText` — gán theo độ sâu như
  /// trước sẽ gửi nhầm thành `aisleName` và server trả rỗng.
  ///
  /// Không khớp trường nào: cấp gốc coi là khu vực, các cấp còn lại bỏ qua
  /// (vẫn hiển thị trên cây nhưng không gửi tham số lọc).
  static SaleLocationLevelKind? _levelKindOf(
    SaleLocationNode node,
    String segment,
    int depth,
  ) {
    final target = segment.trim().toLowerCase();
    for (final level in node.levelEntries) {
      if (level.value.toLowerCase() == target) return level.kind;
    }
    return depth == 0 ? SaleLocationLevelKind.zone : null;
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
          levels: List.unmodifiable(builder.levels),
          locationId: builder.locationId,
          productCount: builder.productCount,
          children: _buildItems(builder.children),
        ),
    ];

    /// Sắp theo thứ tự tự nhiên của nhãn; trùng nhãn thì so tiếp đường dẫn đầy
    /// đủ để kết quả luôn ổn định giữa các lần dựng (`List.sort` không đảm bảo
    /// giữ nguyên thứ tự cũ nên trùng nhãn sẽ ra thứ tự khác nhau mỗi lần).
    items.sort((a, b) {
      final byLabel = compareNatural(a.label, b.label);
      if (byLabel != 0) return byLabel;
      return compareNatural(a.key, b.key);
    });
    return List.unmodifiable(items);
  }

  /// So sánh chuỗi theo thứ tự tự nhiên: cụm chữ số so như số, còn lại so
  /// như chữ.
  ///
  /// So không phân biệt hoa / thường trước (`a1.2` cùng nhóm với `A1.1`),
  /// bằng nhau mới so tiếp có phân biệt để kết quả luôn xác định.
  ///
  /// Nhờ vậy `D2` đứng trước `D10` thay vì bị xếp theo ký tự
  /// (`D1, D10, D11, D2`).
  static int compareNatural(String a, String b) {
    final compare = _compareNaturalExact(a.toLowerCase(), b.toLowerCase());
    if (compare != 0) return compare;
    return _compareNaturalExact(a, b);
  }

  /// So sánh tự nhiên có phân biệt hoa / thường.
  static int _compareNaturalExact(String a, String b) {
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
  });

  /// Tên hiển thị của cấp.
  final String label;

  /// Cấp thụt lề (0 = gốc).
  final int depth;

  /// Các cấp đường dẫn từ gốc tới cấp này.
  final List<String> pathParts;

  /// Các cấp kèm loại tham số lọc đã gom được từ dữ liệu API.
  final List<SaleLocationLevel> levels = [];

  /// Bổ sung cấp có loại tham số (bỏ qua cấp trùng loại + tên).
  void addLevel(SaleLocationLevel entry) {
    final exists = levels.any(
      (e) => e.kind == entry.kind && e.value == entry.value,
    );
    if (!exists) levels.add(entry);
  }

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
