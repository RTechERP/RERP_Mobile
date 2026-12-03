part of 'product_lookup_bloc.dart';

/// State của màn tra cứu sản phẩm theo vị trí kho demo.
///
/// Các cấu trúc dẫn xuất (danh sách đã lọc, map tra cứu, index tìm kiếm)
/// được tính sẵn 1 lần trong bloc rồi lưu vào state, tránh tính lại O(N)
/// ở mỗi lần widget rebuild.
@CopyWith()
class ProductLookupState extends BaseBlocState {
  /// Danh sách kệ & giá để đồ (gộp chung từ API `get-rack-shelves`).
  final List<ProductLookupRackShelf> rackShelves;

  /// Danh sách vị trí / hộp trong kho.
  final List<ProductLookupLocation> locations;

  /// Toàn bộ sản phẩm trong kho — nguồn dữ liệu để tính badge & lọc cục bộ.
  final List<ProductLookupItem> allProducts;

  /// Tổng số sản phẩm trong kho.
  final int totalProductCount;

  /// Danh sách kệ (cấp 1) đã loại bỏ bản ghi bị xoá.
  final List<ProductLookupRackShelf> rackList;

  /// Toàn bộ giá để đồ (cấp 2) đã loại bỏ bản ghi bị xoá.
  final List<ProductLookupRackShelf> shelfList;

  /// Toàn bộ vị trí (cấp 3) đã loại bỏ bản ghi bị xoá.
  final List<ProductLookupLocation> locationList;

  /// Các vị trí chưa được gán giá để đồ nào (nhóm "Vị trí chưa gán").
  final List<ProductLookupLocation> unassignedLocationList;

  /// Tập id các vị trí chưa được gán giá để đồ nào.
  final Set<int> unassignedLocationIdSet;

  /// Map `rackId` → danh sách giá con của kệ đó.
  final Map<int, List<ProductLookupRackShelf>> shelvesByRack;

  /// Map `shelfId` → danh sách vị trí thuộc giá đó.
  final Map<int, List<ProductLookupLocation>> locationsByShelf;

  /// Map `rackId` → bản ghi kệ (tra cứu O(1)).
  final Map<int, ProductLookupRackShelf> rackById;

  /// Map `shelfId` → bản ghi giá (tra cứu O(1)).
  final Map<int, ProductLookupRackShelf> shelfById;

  /// Map `locationId` → bản ghi vị trí (tra cứu O(1)).
  final Map<int, ProductLookupLocation> locationById;

  /// Index tìm kiếm đã lowercase, căn theo vị trí với [allProducts].
  ///
  /// Mỗi phần tử là chuỗi gộp của các trường có thể tìm, nối bằng ký tự
  /// phân cách để tránh khớp chéo giữa 2 trường.
  final List<String> productSearchIndex;

  /// Danh sách sản phẩm đã lọc theo vị trí + từ khoá (tính trong bloc).
  final List<ProductLookupItem> visibleItems;

  /// Số mã QR khác nhau trong danh sách đang hiển thị.
  final int visibleQrCount;

  /// Từ khoá đang tìm kiếm.
  final String keyword;

  /// Id kệ đang lọc (null = tất cả).
  final int? selectedRackId;

  /// Id giá để đồ đang lọc (null = tất cả).
  final int? selectedShelfId;

  /// Id vị trí đang lọc (null = tất cả).
  final int? selectedLocationId;

  /// Đang lọc chỉ những sản phẩm chưa được gán vị trí.
  final bool onlyUnassigned;

  /// Số sản phẩm trong kho chưa được gán vị trí nào.
  final int unassignedProductCount;

  /// Số vị trí trong kho chưa được gán giá để đồ nào.
  final int unassignedLocationCount;

  /// Map `locationId` → số sản phẩm đang nằm tại vị trí đó.
  final Map<int, int> locationCounts;

  /// Map `rackId` → số sản phẩm đang nằm trong kệ đó.
  final Map<int, int> rackCounts;

  /// Map `shelfId` → số sản phẩm đang nằm trong giá đó.
  final Map<int, int> shelfCounts;

  /// Id kho demo dùng cho màn tra cứu.
  static const int warehouseId = 1;

  /// Loại kho demo (`1` = kho demo theo quy ước API).
  static const int warehouseType = 1;

  const ProductLookupState({
    required super.status,
    super.message,
    this.rackShelves = const [],
    this.locations = const [],
    this.allProducts = const [],
    this.totalProductCount = 0,
    this.rackList = const [],
    this.shelfList = const [],
    this.locationList = const [],
    this.unassignedLocationList = const [],
    this.unassignedLocationIdSet = const {},
    this.shelvesByRack = const {},
    this.locationsByShelf = const {},
    this.rackById = const {},
    this.shelfById = const {},
    this.locationById = const {},
    this.productSearchIndex = const [],
    this.visibleItems = const [],
    this.visibleQrCount = 0,
    this.keyword = '',
    this.selectedRackId,
    this.selectedShelfId,
    this.selectedLocationId,
    this.onlyUnassigned = false,
    this.unassignedProductCount = 0,
    this.unassignedLocationCount = 0,
    this.locationCounts = const {},
    this.rackCounts = const {},
    this.shelfCounts = const {},
  });

  /// Trạng thái ban đầu.
  factory ProductLookupState.init() {
    return const ProductLookupState(status: BaseStateStatus.init);
  }

  /// Danh sách kệ (cấp 1), đã bỏ bản ghi bị xoá.
  List<ProductLookupRackShelf> get racks => rackList;

  /// Toàn bộ giá để đồ trong kho — dùng cho cây drawer.
  List<ProductLookupRackShelf> get allShelves => shelfList;

  /// Toàn bộ vị trí trong kho — dùng cho cây drawer.
  List<ProductLookupLocation> get allLocations => locationList;

  /// Các vị trí chưa được gán giá để đồ nào (nhóm "Vị trí chưa gán giá").
  List<ProductLookupLocation> get unassignedLocations => unassignedLocationList;

  /// Tập id các vị trí chưa được gán giá để đồ nào.
  Set<int> get unassignedLocationIds => unassignedLocationIdSet;

  /// Danh sách giá con của 1 kệ.
  List<ProductLookupRackShelf> shelvesOfRack(int? rackId) {
    if (rackId == null) return const [];
    return shelvesByRack[rackId] ?? const [];
  }

  /// Danh sách vị trí thuộc 1 giá.
  List<ProductLookupLocation> locationsOfShelf(int? shelfId) {
    if (shelfId == null) return const [];
    return locationsByShelf[shelfId] ?? const [];
  }

  /// Kệ đang được chọn (null nếu không chọn).
  ProductLookupRackShelf? get selectedRack =>
      selectedRackId == null ? null : rackById[selectedRackId];

  /// Giá đang được chọn (null nếu không chọn).
  ProductLookupRackShelf? get selectedShelf =>
      selectedShelfId == null ? null : shelfById[selectedShelfId];

  /// Vị trí đang được chọn (null nếu không chọn).
  ProductLookupLocation? get selectedLocation =>
      selectedLocationId == null ? null : locationById[selectedLocationId];

  /// Số sản phẩm đang nằm tại 1 vị trí (0 = không có).
  int productCountOf(int? locationId) {
    if (locationId == null) return 0;
    return locationCounts[locationId] ?? 0;
  }

  /// Số sản phẩm đang nằm trong 1 kệ.
  int rackProductCount(int? rackId) {
    if (rackId == null) return 0;
    return rackCounts[rackId] ?? 0;
  }

  /// Số sản phẩm đang nằm trong 1 giá để đồ.
  int shelfProductCount(int? shelfId) {
    if (shelfId == null) return 0;
    return shelfCounts[shelfId] ?? 0;
  }

  /// Đang áp dụng bộ lọc vị trí nào hay không.
  bool get hasLocationFilter =>
      selectedRackId != null ||
      selectedShelfId != null ||
      selectedLocationId != null ||
      onlyUnassigned;

  @override
  List get props => [
    status,
    message,
    rackShelves,
    locations,
    allProducts,
    totalProductCount,
    rackList,
    shelfList,
    locationList,
    unassignedLocationList,
    unassignedLocationIdSet,
    shelvesByRack,
    locationsByShelf,
    rackById,
    shelfById,
    locationById,
    productSearchIndex,
    visibleItems,
    visibleQrCount,
    keyword,
    selectedRackId,
    selectedShelfId,
    selectedLocationId,
    onlyUnassigned,
    unassignedProductCount,
    unassignedLocationCount,
    locationCounts,
    rackCounts,
    shelfCounts,
  ];
}
