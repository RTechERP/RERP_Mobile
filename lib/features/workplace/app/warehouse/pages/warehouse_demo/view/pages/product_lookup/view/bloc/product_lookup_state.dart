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

  /// One-shot: đang tải danh sách sản phẩm sau khi quét mã QR.
  ///
  /// UI dùng để hiện loading overlay cho tới khi có kết quả.
  final bool isScanning;

  /// One-shot: thông báo kết quả quét (không tìm thấy vị trí, v.v).
  final String? scanMessage;

  /// One-shot: mã đã quét cần mở drawer sơ đồ vị trí và điền vào ô tìm kiếm.
  ///
  /// Giá trị này được xóa ngay sau khi drawer áp dụng xong để tránh điền lại.
  final String? drawerSearchKeyword;

  /// Bộ đếm yêu cầu mở drawer sơ đồ vị trí.
  ///
  /// Tăng mỗi lần cần mở drawer → drawer nhận biết yêu cầu mới để điền lại
  /// mã đã quét vào ô tìm kiếm.
  final int drawerSearchRequestId;

  /// Id vị trí đã quét thành công (null = chưa quét được vị trí nào).
  ///
  /// Dùng để đổi màu icon quét QR trên AppBar.
  final int? scannedLocationId;

  /// ===== CHUYỂN VỊ TRÍ =====

  /// Danh sách mã QR thuộc phạm vi vị trí đang chuyển.
  ///
  /// Dựng từ [productsInSelectedScope] — 1 sản phẩm = 1 mã QR.
  final List<ProductLocationQr> transferQrItems;

  /// Tập mã QR sản phẩm đang được chọn để chuyển vị trí.
  final Set<String> selectedTransferQrLabels;

  /// Tập id vị trí đang được chọn làm vị trí đích.
  final Set<int> selectedTransferLocationIds;

  /// Tập id vị trí hiện tại của các mã QR đang chọn.
  ///
  /// Lấy từ API `get-qrcode-locations/{qrCodeId}` — dùng để loại các vị trí
  /// đang đứng khỏi cây chọn vị trí đích (không cho chuyển vào chính ô đó).
  final Set<int> transferCurrentLocationIds;

  /// Đang tải id vị trí hiện tại của các mã QR vừa chọn.
  final bool isLoadingTransferLocations;

  /// Đang gọi API xác nhận chuyển vị trí.
  final bool isSubmittingTransfer;

  /// One-shot: thông báo kết quả xác nhận chuyển vị trí.
  final String? transferMessage;

  /// One-shot: thông báo kết quả là thành công hay lỗi.
  final bool isTransferSuccess;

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
    this.isScanning = false,
    this.scanMessage,
    this.drawerSearchKeyword,
    this.drawerSearchRequestId = 0,
    this.scannedLocationId,
    this.transferQrItems = const [],
    this.selectedTransferQrLabels = const {},
    this.selectedTransferLocationIds = const {},
    this.transferCurrentLocationIds = const {},
    this.isLoadingTransferLocations = false,
    this.isSubmittingTransfer = false,
    this.transferMessage,
    this.isTransferSuccess = false,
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

  /// Toàn bộ sản phẩm thuộc kệ / giá / vị trí đang lọc.
  ///
  /// Khác với [visibleItems] (đã lọc theo từ khoá), danh sách này gồm mọi
  /// sản phẩm nằm trong kệ đang chọn — dùng làm nguồn mã QR cho màn
  /// "Chuyển vị trí".
  ///
  /// Ưu tiên theo cấp đang lọc: vị trí → giá → kệ → toàn bộ danh sách đang
  /// hiển thị.
  List<ProductLookupItem> get productsInSelectedScope {
    final locationId = selectedLocationId;
    if (locationId != null) {
      return allProducts
          .where((e) => e.locationId == locationId)
          .toList(growable: false);
    }

    final shelfId = selectedShelfId;
    if (shelfId != null) {
      return allProducts
          .where((e) => e.assignedShelfId == shelfId)
          .toList(growable: false);
    }

    final rackId = selectedRackId;
    if (rackId != null) {
      return allProducts
          .where((e) => e.assignedRackId == rackId)
          .toList(growable: false);
    }

    return visibleItems;
  }

  /// Đang áp dụng bộ lọc vị trí nào hay không.
  bool get hasLocationFilter =>
      selectedRackId != null ||
      selectedShelfId != null ||
      selectedLocationId != null ||
      onlyUnassigned;

  /// ===== CHUYỂN VỊ TRÍ =====

  /// Đang chọn mã QR nào chưa.
  bool get hasSelectedTransferQr => selectedTransferQrLabels.isNotEmpty;

  /// Đang chọn vị trí đích nào chưa.
  bool get hasSelectedTransferLocation =>
      selectedTransferLocationIds.isNotEmpty;

  /// Vị trí hiện tại của sản phẩm đang chuyển.
  ///
  /// Lấy từ bộ lọc vị trí đã truyền vào từ màn tra cứu (kệ › giá › vị
  /// trí) — **không** gộp từ các mã QR đang chọn, nên nhãn không bị đổi
  /// theo từng lần chọn sản phẩm.
  String get transferCurrentLocationLabel {
    final location = selectedLocation;
    final shelf = selectedShelf;
    final rack = selectedRack;

    final parts = <String>[
      if (rack != null) rack.nameLabel,
      if (shelf != null) shelf.nameLabel,
      if (location != null) location.secondaryLabel,
    ];
    if (parts.isNotEmpty) return parts.join(' › ');

    /// Chưa lọc theo vị trí cụ thể → lấy đường dẫn của sản phẩm đầu tiên
    /// trong phạm vi.
    final scope = productsInSelectedScope;
    if (scope.isNotEmpty) return scope.first.locationPath;

    return '--';
  }

  /// Số sản phẩm trong phạm vi vị trí đang chuyển.
  int get transferProductCount => productsInSelectedScope.length;

  /// Id mã QR sản phẩm (RTC QR code ID) của các mã QR đang chọn.
  ///
  /// Lấy từ `ProductRTCQRCodeID` của sản phẩm — đây là giá trị gửi lên
  /// `assign-qrcode-locations` trong `productRTCQRCodeIDs`.
  List<int> get selectedTransferQrIds {
    final ids = <int>[];
    for (final item in transferQrItems) {
      if (!selectedTransferQrLabels.contains(item.qrLabel)) continue;
      final id = item.id;
      if (id != null && id > 0) ids.add(id);
    }
    return ids;
  }

  /// Id các vị trí đích đang chọn — gửi lên `assign-qrcode-locations` trong
  /// `locationIDs`.
  List<int> get selectedTransferLocationIdList =>
      selectedTransferLocationIds.toList(growable: false);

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
    isScanning,
    scanMessage,
    drawerSearchKeyword,
    drawerSearchRequestId,
    scannedLocationId,
    transferQrItems,
    selectedTransferQrLabels,
    selectedTransferLocationIds,
    transferCurrentLocationIds,
    isLoadingTransferLocations,
    isSubmittingTransfer,
    transferMessage,
    isTransferSuccess,
  ];
}
