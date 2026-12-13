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

  /// Id kho đang tra cứu.
  static const int warehouseId = 1;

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

  @override
  List get props => [
    status,
    message,
    locations,
    products,
    rootItems,
    nodeById,
    totalProductCount,
    visibleItems,
    keyword,
    productGroupId,
    selectedLocationId,
    includeUnassigned,
    isProductsLoading,
  ];
}
