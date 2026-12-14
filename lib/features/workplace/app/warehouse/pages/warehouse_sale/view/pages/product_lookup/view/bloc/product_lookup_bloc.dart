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

  /// Tải danh sách sản phẩm tồn để chọn khi chuyển đổi vị trí.
  ///
  /// Lấy theo kho của khu vực đang chọn từ menu; chưa lọc vị trí thì dùng kho
  /// mặc định của màn tra cứu.
  Future<void> _onLoadAssignInventories(
    Emitter<ProductLookupSaleState> emit,
  ) async {
    emit(state.copyWith(isAssignInventoriesLoading: true));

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
        assignProductGroupOptions: _sortedGroupOptions(groupOptions),
        assignVisibleInventories: items,
        assignKeyword: '',

        /// Lọc nhóm về "tất cả" mỗi lần tải lại danh sách.
        assignProductGroupId: null,

        /// Bloc là singleton dùng chung với màn tra cứu, nên lựa chọn của lần
        /// chuyển đổi trước vẫn còn trong state. Mỗi lần mở lại màn chuyển đổi
        /// phải xoá sạch để không hiện sẵn sản phẩm / vị trí đã chọn từ trước.
        selectedAssignInventoryIds: const {},
        selectedAssignLocationIds: const {},
        assignVisibleSelectedCount: 0,
        assignMessage: null,
        isAssignSuccess: false,
        isAssignInventoriesLoading: false,
      ),
    );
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
  }) {
    final items = state.assignInventories;

    final List<SaleAssignInventory> matched;
    if (keyword.isEmpty && productGroupId == null) {
      matched = items;
    } else {
      final searchIndex = state.assignSearchIndex;
      matched = <SaleAssignInventory>[];
      for (var i = 0; i < items.length; i++) {
        if (productGroupId != null &&
            items[i].productGroupId != productGroupId) {
          continue;
        }
        if (keyword.isNotEmpty &&
            (i >= searchIndex.length || !searchIndex[i].contains(keyword))) {
          continue;
        }
        matched.add(items[i]);
      }
    }

    emit(
      state.copyWith(
        assignKeyword: keyword,
        assignProductGroupId: productGroupId,
        assignVisibleInventories: matched,
        assignVisibleSelectedCount: _visibleSelectedCount(
          matched,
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
      state.copyWith(selectedAssignLocationIds: selected, assignMessage: null),
    );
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

    emit(state.copyWith(isAssignSubmitting: true, assignMessage: null));

    final res = await _repo.assignProductLocations(
      warehouseId: state.warehouseId,
      inventoryIds: state.assignableInventoryIds,

      /// Id sản phẩm sale của đúng các dòng tồn đang chọn (bỏ null / trùng).
      productSaleIds: state.selectedAssignProductSaleIds,

      locationIds: state.selectedAssignLocationIds.toList(growable: false),

      /// Luôn thay thế vị trí cũ bằng vị trí mới.
      replaceExisting: true,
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
        assignVisibleSelectedCount: 0,
        assignMessage:
            'Đã chuyển ${result.updatedProductCount ?? 0} sản phẩm tới '
            '${result.locationCount ?? 0} vị trí',
        isAssignSuccess: true,
      ),
    );

    await _onFetch(emit);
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
