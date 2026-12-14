part of 'product_lookup_bloc.dart';

/// State của màn tra cứu sản phẩm theo sơ đồ vị trí kho sale.
///
/// Các cấu trúc dẫn xuất (cây vị trí, map tra cứu, bộ đếm sản phẩm) được tính
/// sẵn 1 lần trong bloc rồi lưu vào state, tránh tính lại O(N) ở mỗi lần
/// widget rebuild.
@CopyWith()
class ProductLookupSaleState extends BaseBlocState {
  /// Danh sách node vị trí phẳng từ API `get-all`.
  final List<SaleLocationNode> locations;

  /// Danh sách sản phẩm từ API `search-products`.
  final List<SaleProduct> products;

  /// Các cấp gốc của cây sơ đồ vị trí.
  final List<SaleLocationTreeItem> rootItems;

  /// Map `nodeId` → node gốc từ API (tra cứu O(1)).
  final Map<int, SaleLocationNode> nodeById;

  /// Tổng số sản phẩm đã gán vị trí (cộng dồn `ProductCount` của cây).
  final int totalProductCount;

  /// Danh sách sản phẩm đang hiển thị.
  final List<SaleProduct> visibleItems;

  /// Từ khoá đang tìm kiếm.
  final String keyword;

  /// Id nhóm sản phẩm đang lọc (`0` = tất cả).
  final int productGroupId;

  /// Id node vị trí đang chọn (null = tất cả).
  final int? selectedLocationId;

  /// Có lấy cả sản phẩm chưa gán vị trí hay không.
  final bool includeUnassigned;

  /// Đang tải lại danh sách sản phẩm sau khi đổi bộ lọc hay không.
  ///
  /// Tách khỏi [status] để cây vị trí trong drawer không bị thay bằng skeleton
  /// mỗi lần chọn node.
  final bool isProductsLoading;

  /// Danh sách sản phẩm tồn tải về cho bước chuyển đổi vị trí.
  final List<SaleAssignInventory> assignInventories;

  /// Map `InventoryID` → sản phẩm tồn (tra cứu O(1) thay vì duyệt cả danh sách).
  final Map<int, SaleAssignInventory> assignInventoryById;

  /// Danh sách sản phẩm tồn đang hiển thị (đã lọc theo [assignKeyword]).
  ///
  /// Kho có thể vài chục nghìn dòng nên UI chỉ dựng danh sách này, không dựng
  /// toàn bộ [assignInventories].
  final List<SaleAssignInventory> assignVisibleInventories;

  /// Chuỗi tìm kiếm đã chuẩn hoá của từng dòng, song song theo chỉ số với
  /// [assignInventories] (dựng 1 lần lúc tải để lọc không phải ghép chuỗi lại).
  final List<String> assignSearchIndex;

  /// Từ khoá lọc sản phẩm tồn ở bước chuyển đổi.
  final String assignKeyword;

  /// Nhóm sản phẩm đang lọc ở bước chuyển đổi (null = hiện mọi nhóm).
  final int? assignProductGroupId;

  /// Các nhóm sản phẩm có sản phẩm tồn: id → tên (`13` → `KHO DỰ ÁN`).
  ///
  /// Dựng sẵn 1 lần lúc tải, đã sắp theo tên tự nhiên, để dải chip không phải
  /// duyệt lại vài chục nghìn dòng ở mỗi lần rebuild.
  final Map<int, String> assignProductGroupOptions;

  /// Nhãn chip cho các dòng API không trả nhóm sản phẩm.
  static const String unknownProductGroupLabel = 'Chưa có nhóm';

  /// Số sản phẩm đã chọn nằm trong danh sách đang hiển thị.
  ///
  /// Tính sẵn trong bloc thay vì đếm lại mỗi lần widget rebuild: danh sách có
  /// thể vài chục nghìn dòng nên không thể quét toàn bộ ở mỗi frame.
  final int assignVisibleSelectedCount;

  /// Đang tải danh sách sản phẩm tồn hay không.
  final bool isAssignInventoriesLoading;

  /// Các sản phẩm tồn đã chọn để chuyển đổi.
  final Set<int> selectedAssignInventoryIds;

  /// Các id vị trí đích đã chọn.
  final Set<int> selectedAssignLocationIds;

  /// Đang gửi yêu cầu chuyển đổi hay không.
  final bool isAssignSubmitting;

  /// Thông báo của bước chuyển đổi.
  final String? assignMessage;

  /// Bước chuyển đổi vừa thành công hay không.
  final bool isAssignSuccess;

  /// Id kho đang tra cứu (theo khu vực đã chọn từ menu).
  final int warehouseId;

  /// Id kho mặc định khi chưa chọn khu vực (Kho HN).
  static const int defaultWarehouseId = 1;

  const ProductLookupSaleState({
    required super.status,
    super.message,
    this.locations = const [],
    this.products = const [],
    this.rootItems = const [],
    this.nodeById = const {},
    this.totalProductCount = 0,
    this.visibleItems = const [],
    this.keyword = '',
    this.productGroupId = 0,
    this.selectedLocationId,
    this.includeUnassigned = false,
    this.isProductsLoading = false,
    this.assignInventories = const [],
    this.assignInventoryById = const {},
    this.assignVisibleInventories = const [],
    this.assignSearchIndex = const [],
    this.assignKeyword = '',
    this.assignProductGroupId,
    this.assignProductGroupOptions = const {},
    this.assignVisibleSelectedCount = 0,
    this.isAssignInventoriesLoading = false,
    this.selectedAssignInventoryIds = const {},
    this.selectedAssignLocationIds = const {},
    this.isAssignSubmitting = false,
    this.assignMessage,
    this.isAssignSuccess = false,
    this.warehouseId = defaultWarehouseId,
  });

  /// Trạng thái ban đầu.
  factory ProductLookupSaleState.init() {
    return const ProductLookupSaleState(status: BaseStateStatus.init);
  }

  /// Node vị trí đang chọn (null nếu không chọn).
  SaleLocationNode? get selectedNode =>
      selectedLocationId == null ? null : nodeById[selectedLocationId];

  /// Map `locationId` → cấp lá trên cây tương ứng.
  ///
  /// Cấp lá là nơi duy nhất mang id vị trí, dùng để lấy lại tên các cấp khi
  /// gọi API lọc sản phẩm.
  Map<int, SaleLocationTreeItem> get treeItemByLocationId {
    final result = <int, SaleLocationTreeItem>{};

    void walk(SaleLocationTreeItem item) {
      final id = item.locationId;
      if (id != null) result[id] = item;
      for (final child in item.children) {
        walk(child);
      }
    }

    for (final root in rootItems) {
      walk(root);
    }
    return result;
  }

  /// Đang áp dụng bộ lọc vị trí nào hay không.
  bool get hasLocationFilter => selectedLocationId != null;

  /// Đang áp dụng bộ lọc nào hay không (vị trí / nhóm / từ khoá / chưa gán).
  bool get hasAnyFilter =>
      selectedLocationId != null ||
      productGroupId != 0 ||
      keyword.trim().isNotEmpty ||
      includeUnassigned;

  /// Đường dẫn vị trí đang chọn dạng `DỰ ÁN › Dãy 1 › A1.1`.
  ///
  /// Bao gồm cả các cấp cha để người dùng biết mình đang lọc ở đâu trong cây.
  List<String> get selectedLocationPathParts {
    final id = selectedLocationId;
    if (id == null) return const [];

    final item = treeItemByLocationId[id];
    if (item != null) return item.pathParts;

    final node = selectedNode;
    return node?.pathParts ?? const [];
  }

  /// Số sản phẩm đang nằm tại 1 cấp trên cây, gồm cả các cấp con của nó.
  ///
  /// Badge trên cây hiển thị số này để cấp cha gom đủ sản phẩm của cả nhánh.
  /// Đếm theo `ProductCount` do API trả về, không đếm số dòng sản phẩm: cùng
  /// một vị trí có thể ứng với nhiều bản ghi trùng đường dẫn, và một dòng sản
  /// phẩm có thể ứng với nhiều vị trí.
  int productCountOf(SaleLocationTreeItem? item) {
    if (item == null) return totalProductCount;
    return _countOf(item);
  }

  /// Đệ quy cộng dồn số sản phẩm của một cấp và toàn bộ nhánh con.
  static int _countOf(SaleLocationTreeItem item) {
    var count = item.productCount ?? 0;
    for (final child in item.children) {
      count += _countOf(child);
    }
    return count;
  }

  /// ===== CHUYỂN ĐỔI VỊ TRÍ =====

  /// Các sản phẩm tồn đang được chọn.
  ///
  /// Lấy từ map id → sản phẩm nên không phụ thuộc danh sách đang hiển thị:
  /// đổi từ khoá lọc vẫn giữ nguyên các dòng đã chọn.
  List<SaleAssignInventory> get selectedAssignInventories => [
    for (final id in selectedAssignInventoryIds)
      if (assignInventoryById[id] != null) assignInventoryById[id]!,
  ];

  /// Đã chọn sản phẩm tồn nào chưa.
  bool get hasSelectedAssignInventory => selectedAssignInventoryIds.isNotEmpty;

  /// Đã chọn vị trí đích nào chưa.
  bool get hasSelectedAssignLocation => selectedAssignLocationIds.isNotEmpty;

  /// Số mã sản phẩm khác nhau trong các sản phẩm tồn đang chọn.
  int get selectedAssignProductCount => selectedAssignProductSaleIds.length;

  /// Id sản phẩm sale của các dòng tồn đang chọn.
  ///
  /// Gửi kèm `inventoryIDs` trong payload `assign-product-locations`; bỏ id
  /// null và id trùng (nhiều dòng tồn có thể cùng một sản phẩm).
  List<int> get selectedAssignProductSaleIds {
    final result = <int>{};
    for (final id in assignableInventoryIds) {
      final productSaleId = assignInventoryById[id]?.productSaleId;
      if (productSaleId != null && productSaleId > 0) result.add(productSaleId);
    }
    return result.toList(growable: false);
  }

  /// Id các dòng tồn thực sự còn trong dữ liệu để gửi lên server.
  ///
  /// Lọc theo [assignInventoryById] để `inventoryIDs` và `productSaleIDs`
  /// luôn khớp nhau, kể cả khi lựa chọn còn sót id của lần tải trước.
  List<int> get assignableInventoryIds => [
    for (final id in selectedAssignInventoryIds)
      if (assignInventoryById.containsKey(id)) id,
  ];

  /// Tổng số lượng tồn của các sản phẩm đang chọn.
  double get selectedAssignTotalQuantity => selectedAssignInventories.fold(
    0,
    (sum, e) => sum + (e.totalQuantityLast ?? 0),
  );

  /// Đang chuyển đổi có hợp lệ để bấm Lưu hay không.
  bool get canConfirmAssign =>
      !isAssignSubmitting &&
      hasSelectedAssignInventory &&
      hasSelectedAssignLocation;

  /// Các trường dùng để so sánh state.
  ///
  /// Các cấu trúc lớn (tồn kho có thể vài chục nghìn dòng) được bọc trong
  /// [_Identity]: Equatable so sánh chúng theo danh tính thay vì duyệt từng
  /// phần tử. Chúng chỉ bị thay bằng instance mới khi dữ liệu thật sự đổi, còn
  /// mỗi lần chọn sản phẩm thì giữ nguyên instance.
  @override
  List get props => [
    status,
    message,
    _Identity(locations),
    _Identity(products),
    _Identity(rootItems),
    _Identity(nodeById),
    totalProductCount,
    _Identity(visibleItems),
    keyword,
    productGroupId,
    selectedLocationId,
    includeUnassigned,
    isProductsLoading,
    _Identity(assignInventories),
    _Identity(assignInventoryById),
    _Identity(assignVisibleInventories),
    _Identity(assignSearchIndex),
    assignKeyword,
    assignProductGroupId,
    _Identity(assignProductGroupOptions),
    assignVisibleSelectedCount,
    isAssignInventoriesLoading,
    selectedAssignInventoryIds,
    selectedAssignLocationIds,
    isAssignSubmitting,
    assignMessage,
    isAssignSuccess,
    warehouseId,
  ];
}

/// Bọc 1 giá trị để Equatable so sánh theo danh tính.
///
/// Dùng cho các danh sách / map lớn: so sánh sâu sẽ duyệt toàn bộ phần tử ở mỗi
/// lần emit state, trong khi thực tế chỉ cần biết instance có đổi hay không.
class _Identity {
  const _Identity(this.value);

  /// Giá trị gốc.
  final Object? value;

  @override
  bool operator ==(Object other) =>
      other is _Identity && identical(other.value, value);

  @override
  int get hashCode => identityHashCode(value);
}
