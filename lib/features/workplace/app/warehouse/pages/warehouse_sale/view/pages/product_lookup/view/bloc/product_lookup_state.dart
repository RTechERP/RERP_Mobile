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

  /// Các node gốc của cây vị trí.
  final List<SaleLocationNode> rootNodes;

  /// Map `parentId` → danh sách node con.
  final Map<int, List<SaleLocationNode>> childrenByParent;

  /// Map `nodeId` → node (tra cứu O(1)).
  final Map<int, SaleLocationNode> nodeById;

  /// Map `locationId` → số sản phẩm đang nằm tại vị trí đó.
  final Map<int, int> productCountByLocation;

  /// Tổng số sản phẩm trong kho.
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

  /// One-shot: đang tải danh sách sản phẩm sau khi quét mã QR.
  final bool isScanning;

  /// One-shot: thông báo kết quả quét.
  final String? scanMessage;

  /// One-shot: mã đã quét cần mở drawer sơ đồ vị trí và điền vào ô tìm kiếm.
  final String? drawerSearchKeyword;

  /// Bộ đếm yêu cầu mở drawer sơ đồ vị trí.
  final int drawerSearchRequestId;

  /// Id vị trí đã quét thành công (null = chưa quét được vị trí nào).
  final int? scannedLocationId;

  /// Id kho đang tra cứu.
  static const int warehouseId = 1;

  const ProductLookupSaleState({
    required super.status,
    super.message,
    this.locations = const [],
    this.products = const [],
    this.rootNodes = const [],
    this.childrenByParent = const {},
    this.nodeById = const {},
    this.productCountByLocation = const {},
    this.totalProductCount = 0,
    this.visibleItems = const [],
    this.keyword = '',
    this.productGroupId = 0,
    this.selectedLocationId,
    this.includeUnassigned = false,
    this.isScanning = false,
    this.scanMessage,
    this.drawerSearchKeyword,
    this.drawerSearchRequestId = 0,
    this.scannedLocationId,
  });

  /// Trạng thái ban đầu.
  factory ProductLookupSaleState.init() {
    return const ProductLookupSaleState(status: BaseStateStatus.init);
  }

  /// Node vị trí đang chọn (null nếu không chọn).
  SaleLocationNode? get selectedNode =>
      selectedLocationId == null ? null : nodeById[selectedLocationId];

  /// Đang áp dụng bộ lọc vị trí nào hay không.
  bool get hasLocationFilter => selectedLocationId != null;

  /// Đang áp dụng bộ lọc nào hay không (vị trí / nhóm / từ khoá / chưa gán).
  bool get hasAnyFilter =>
      selectedLocationId != null ||
      productGroupId != 0 ||
      keyword.trim().isNotEmpty ||
      includeUnassigned;

  /// Đường dẫn vị trí đang chọn dạng `BQMS › Pallet 1`.
  ///
  /// Bao gồm cả các cấp cha để người dùng biết mình đang lọc ở đâu trong cây.
  List<String> get selectedLocationPathParts {
    final node = selectedNode;
    if (node == null) return const [];
    return node.pathParts;
  }

  /// Danh sách node con của 1 node (rỗng nếu là node lá).
  List<SaleLocationNode> childrenOf(int? parentId) {
    if (parentId == null) return rootNodes;
    return childrenByParent[parentId] ?? const [];
  }

  /// Số sản phẩm đang nằm tại 1 vị trí, gồm cả các cấp con của nó.
  ///
  /// Badge trên cây hiển thị số này để node cha gom đủ sản phẩm của cả nhánh.
  int productCountOf(int? locationId) {
    if (locationId == null) return totalProductCount;

    var count = productCountByLocation[locationId] ?? 0;
    for (final child in childrenOf(locationId)) {
      count += productCountOf(child.id);
    }
    return count;
  }

  @override
  List get props => [
    status,
    message,
    locations,
    products,
    rootNodes,
    childrenByParent,
    nodeById,
    productCountByLocation,
    totalProductCount,
    visibleItems,
    keyword,
    productGroupId,
    selectedLocationId,
    includeUnassigned,
    isScanning,
    scanMessage,
    drawerSearchKeyword,
    drawerSearchRequestId,
    scannedLocationId,
  ];
}
