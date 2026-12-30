part of 'inventory_check_bloc.dart';

/// Giá trị lọc của nhóm "Chưa có vị trí" trong [InventoryCheckSaleState.locationFilter].
///
/// Dùng chuỗi hằng thay vì `null` vì `null` là "không lọc vị trí".
const String kNoLocationFilter = '__no_location__';

/// Giá trị lọc "mọi vị trí" trong [InventoryCheckSaleState.locationFilter].
///
/// Khác `null` ("không lọc, gồm cả sản phẩm chưa có vị trí"): chỉ lấy sản phẩm
/// đã có ít nhất một ô trong `AddressBox`, đúng với số liệu ô "Có vị trí".
const String kAnyLocationFilter = '__any_location__';

/// Id giả của nhóm "Chưa phân nhóm" trong
/// [InventoryCheckSaleState.sheetProductGroupId].
///
/// Các dòng API trả `ProductGroupID` null / 0 hoặc tên nhóm rỗng được gom vào
/// nhóm này; dùng số âm để không trùng id nhóm thật (luôn dương).
const int kUngroupedProductGroupId = -1;

/// Một nhóm sản phẩm trong phiếu kiểm kê kho Sale, kèm số sản phẩm / số đã kiểm.
///
/// Nhóm lấy trực tiếp từ `ProductGroupID` / `ProductGroupName` của từng dòng
/// sản phẩm trong API `get-inventory-sheet`, không gọi thêm API danh mục nhóm.
class InventorySheetProductGroupSale extends Equatable {
  const InventorySheetProductGroupSale({
    required this.id,
    required this.name,
    required this.total,
    required this.counted,
  });

  /// Id nhóm sản phẩm (`ProductGroupID`, null nếu API không trả).
  final int? id;

  /// Tên nhóm sản phẩm (`ProductGroupName`).
  final String name;

  /// Tổng số sản phẩm thuộc nhóm.
  final int total;

  /// Số sản phẩm đã kiểm.
  final int counted;

  @override
  List<Object?> get props => [id, name, total, counted];
}

/// Một vị trí cụ thể trong phiếu kiểm kê kho Sale, kèm số sản phẩm / số đã kiểm.
///
/// Vị trí ở kho Sale là các ô lưu trữ trong chuỗi `AddressBox` của từng dòng
/// sản phẩm (không có cây vị trí / Modula như kho Demo), nên danh sách được
/// gom nhóm theo tiền tố mã vị trí (xem [InventorySheetLocationGroup]).
class InventorySheetLocationSale extends Equatable {
  const InventorySheetLocationSale({
    required this.name,
    required this.total,
    required this.counted,
    this.completed = 0,
    this.locationId = 0,
  });

  /// Tên vị trí đầy đủ (một ô tách từ `AddressBox`).
  final String name;

  /// Tổng số sản phẩm thuộc vị trí.
  final int total;

  /// Số sản phẩm đã kiểm.
  final int counted;

  /// Số dòng đã xác nhận hoàn thành tại vị trí (`IsComplete = true`).
  final int completed;

  /// Id vị trí (`LocationID`, 0 nếu chưa gán vị trí mới).
  final int locationId;

  /// Đã hoàn thành toàn bộ dòng của vị trí hay chưa.
  bool get isCompleted => total > 0 && completed >= total;

  @override
  List<Object?> get props => [name, total, counted, completed, locationId];
}

/// Nhóm vị trí cùng tiền tố mã (vd `G1` gồm `G1.2`, `G1.5`...).
///
/// Chạm vào nhóm sẽ expand ra danh sách vị trí con; nhóm cũng hiển thị tổng
/// số sản phẩm / số đã kiểm của cả nhánh để người kiểm kê biết cần đi đâu.
class InventorySheetLocationGroup extends Equatable {
  const InventorySheetLocationGroup({
    required this.key,
    required this.title,
    required this.locations,
  });

  /// Khoá nhóm (dùng cho trạng thái expand), vd `G1`.
  final String key;

  /// Nhãn hiển thị của nhóm, vd `G1`.
  final String title;

  /// Các vị trí con thuộc nhóm.
  final List<InventorySheetLocationSale> locations;

  /// Tổng số sản phẩm của cả nhóm.
  int get total => locations.fold(0, (sum, e) => sum + e.total);

  /// Số sản phẩm đã kiểm của cả nhóm.
  int get counted => locations.fold(0, (sum, e) => sum + e.counted);

  /// Số dòng đã hoàn thành của cả nhóm.
  int get completed => locations.fold(0, (sum, e) => sum + e.completed);

  /// Đã hoàn thành toàn bộ vị trí con trong nhóm hay chưa.
  bool get isCompleted =>
      locations.isNotEmpty && locations.every((e) => e.isCompleted);

  @override
  List<Object?> get props => [key, title, locations];
}

/// So sánh 2 chuỗi theo thứ tự tự nhiên (số so sánh bằng giá trị).
///
/// Cần thiết để `Tầng 2` đứng trước `Tầng 10` thay vì ngược lại.
int naturalCompare(String a, String b) {
  final aParts = _splitDigits(a);
  final bParts = _splitDigits(b);

  final length = aParts.length < bParts.length ? aParts.length : bParts.length;
  for (var i = 0; i < length; i++) {
    final aPart = aParts[i];
    final bPart = bParts[i];

    if (aPart is int && bPart is int) {
      if (aPart != bPart) return aPart.compareTo(bPart);
      continue;
    }

    final compare = aPart.toString().compareTo(bPart.toString());
    if (compare != 0) return compare;
  }

  return aParts.length.compareTo(bParts.length);
}

/// Tách chuỗi thành các đoạn: số thành `int`, chữ thành `String`.
List<Object> _splitDigits(String value) {
  final parts = <Object>[];
  final buffer = StringBuffer();
  final digits = StringBuffer();

  void flush() {
    if (buffer.isNotEmpty) {
      parts.add(buffer.toString());
      buffer.clear();
    }
    if (digits.isNotEmpty) {
      parts.add(int.parse(digits.toString()));
      digits.clear();
    }
  }

  for (final rune in value.runes) {
    if (rune >= 48 && rune <= 57) {
      digits.writeCharCode(rune);
      continue;
    }
    flush();
    buffer.writeCharCode(rune);
  }
  flush();

  return parts;
}

/// Một dòng kiểm kê đã nhập nhưng chưa lưu lên server.
///
/// Dùng làm "nháp" cho đến khi người dùng bấm "Xác nhận đã kiểm vị trí" thì
/// mới gửi toàn bộ lên API `save-count-details`.
class InventoryCountSaleStagedEdit {
  const InventoryCountSaleStagedEdit({
    required this.rowKey,
    required this.itemId,
    required this.productSaleId,
    required this.quantityActual,
    this.hasQuantity = true,
    required this.note,
    this.locationId = 0,
    this.inventoryQuantity = 0,
    this.totalQuantityLastActual = 0,
    this.isComplete = false,
    this.pickedLocationIds = const [],
    this.pickedLocationLabels = const [],
    this.pickedLocationQuantities = const {},
    this.hasPickedLocations = false,
  });

  /// Khoá duy nhất của dòng sản phẩm (xem [InventoryCountSaleSheetItem.stagedKey]).
  ///
  /// Dùng làm key trong [InventoryCheckSaleState.stagedCountEdits] vì `ID` dòng
  /// chi tiết có thể = 0 cho nhiều sản phẩm khác nhau.
  final String rowKey;

  /// Id dòng chi tiết trong phiếu (0 nếu sản phẩm chưa từng được lưu).
  final int itemId;

  /// Id sản phẩm bán (`ProductSaleID`).
  final int productSaleId;

  /// Số lượng thực tế đã kiểm (có nghĩa khi [hasQuantity] là `true`).
  final double quantityActual;

  /// Đã nhập số lượng thực tế hay chỉ lưu vị trí (chưa nhập số lượng).
  ///
  /// Nháp chỉ lưu vị trí không được gửi lên `save-count-details` khi bấm
  /// "Xác nhận đã kiểm vị trí", tránh lưu nhầm số lượng 0 cho sản phẩm chưa đếm.
  final bool hasQuantity;

  /// Ghi chú kèm theo (chỉ có nghĩa khi [hasQuantity] là `true`).
  final String note;

  /// Id vị trí của dòng phiếu (`LocationID`, 0 nếu SP chưa gán vị trí).
  ///
  /// Backend khớp bản ghi theo cặp `(ProductSaleID, LocationID)` nên bắt
  /// buộc truyền kèm trong `save-count-details` (MD mục 7.2).
  final int locationId;

  /// Số lượng kỳ vọng tại vị trí này (`InventoryQuantity` từ phiếu).
  final double inventoryQuantity;

  /// Tổng tồn thực tế của cả sản phẩm (`TotalQuantityLastActual` từ phiếu).
  ///
  /// Dùng làm tổng phân bổ khi gán vị trí trong kiểm kê. Nguồn này lệch
  /// với `TotalQuantityLast` của bản ghi tồn ở một số sản phẩm (vd phiếu
  /// hiện 40 nhưng bản ghi tồn trả 20) — gửi theo bản ghi tồn sẽ chỉ gán
  /// 20 vào vị trí đích dù người dùng chuyển toàn bộ sản phẩm.
  final double totalQuantityLastActual;

  /// Chốt hoàn thành dòng vị trí ngay khi lưu số lượng (MD mục 7.2), chỉ
  /// `true` khi người dùng bấm "Xác nhận đã kiểm vị trí".
  final bool isComplete;

  /// Toàn bộ id vị trí người dùng xác nhận lần cuối trong picker (cả cũ + mới).
  ///
  /// BLoC gửi danh sách này trực tiếp cho `assign-product-locations` với
  /// `replaceExisting: true` → bỏ tick ô nào là ô đó bị loại bỏ, giữ tick ô
  /// nào thì ô đó được giữ. Chỉ dùng khi [hasPickedLocations] là `true`.
  final List<int> pickedLocationIds;

  /// Đường dẫn các vị trí mới để hiển thị trên UI (không gửi lên server).
  final List<String> pickedLocationLabels;

  /// Số lượng thủ kho nhập để phân bổ theo từng vị trí đã chọn.
  ///
  /// Key là id vị trí. Chỉ có giá trị khi chọn từ 2 vị trí trở lên và sản
  /// phẩm còn tồn: tổng các vị trí phải đúng bằng tồn của sản phẩm. Map
  /// rỗng = chưa nhập thủ công, BLoC tự suy phân bổ từ `LocationQty` cũ.
  final Map<int, double> pickedLocationQuantities;

  /// Người dùng đã xác nhận picker vị trí hay chưa (kể cả khi bỏ hết tick).
  final bool hasPickedLocations;

  /// Payload gửi API `save-count-details` (MD mục 7.2).
  ///
  /// Server khớp theo cặp `(ProductSaleID, LocationID)` và chốt hoàn thành
  /// luôn dòng vị trí đó khi `IsComplete = true` nên cả hai trường đều phải
  /// có mặt.
  ///
  /// `save-count-details` khai báo `InventoryQuantity` là `Nullable<int>`,
  /// nên dù model phiếu giữ `double` để đọc được `.xx`, khi gửi phải ép về
  /// `int` (làm tròn) nếu không server trả 400. `QuantityActual` giữ nguyên
  /// phần thập phân (`.xx`) nếu có.
  Map<String, dynamic> toJson() => {
    'ID': itemId,
    'ProductSaleID': productSaleId,
    'LocationID': locationId,
    'InventoryQuantity': inventoryQuantity.round(),
    'QuantityActual': quantityActual,
    'Note': note,
    'IsComplete': isComplete,
  };
}

/// Bộ lọc sắp xếp danh sách sản phẩm trong phiếu kiểm kê.
enum InventoryCheckSaleSheetFilter {
  /// Hiển thị tất cả sản phẩm.
  all('Tất cả'),

  /// Chỉ hiển thị sản phẩm đã kiểm kê.
  counted('Đã kiểm'),

  /// Chỉ hiển thị sản phẩm chưa kiểm kê.
  notCounted('Chưa kiểm'),

  /// Sản phẩm chưa kiểm kê và còn tồn trong kho (mã có tồn).
  notCountedInStock('Chưa kiểm - có tồn'),

  /// Sản phẩm chưa kiểm kê và không còn tồn trong kho (mã không có tồn).
  notCountedOutStock('Chưa kiểm - không tồn'),

  /// Chỉ hiển thị sản phẩm có chênh lệch số lượng.
  difference('Chênh lệch');

  const InventoryCheckSaleSheetFilter(this.label);

  /// Nhãn hiển thị trên tab lọc.
  final String label;

  /// Bộ lọc mặc định khi vào tab sản phẩm.
  ///
  /// Mặc định là "Chưa kiểm" vì người kiểm kê chỉ cần làm việc với những
  /// sản phẩm còn lại, không phải xem lại toàn bộ danh sách.
  static const InventoryCheckSaleSheetFilter defaultFilter =
      InventoryCheckSaleSheetFilter.notCounted;
}

/// State của màn danh sách đợt kiểm kê kho.
@CopyWith()
class InventoryCheckSaleState extends BaseBlocState {
  /// Danh sách đợt kiểm kê từ API.
  final List<InventoryCountSaleItem> items;

  /// Danh sách nhân viên được giao kiểm kê (để chọn trong sheet lọc).
  final List<InventoryCheckSaleEmployee> employees;

  /// Danh sách kho lấy từ API `get-warehouses` (để chọn trong sheet khi
  /// tạo / sửa đợt kiểm kê).
  final List<InventoryCheckSaleWarehouse> warehouses;

  /// Từ khoá đang tìm kiếm (rỗng = không tìm).
  final String searchKeyword;

  /// Id nhân viên kiểm kê đang lọc (null = tất cả).
  final int? employeeId;

  /// Id kho đang lọc (null = tất cả).
  final int? warehouseId;

  /// Id nhóm sản phẩm đang lọc (null = tất cả).
  ///
  /// Nhóm sản phẩm gắn với từng kho nên khi đổi kho bộ lọc này được bỏ chọn.
  final int? productGroupId;

  /// Khoảng ngày đang lọc.
  final DateTime? dateStart;
  final DateTime? dateEnd;

  /// Mã đợt kiểm kê sinh từ API `generate-code` (dùng ở màn tạo mới).
  final String? generatedCode;

  /// Đang sinh mã đợt kiểm kê.
  final bool isGeneratingCode;

  /// Đang lưu đợt kiểm kê.
  final bool isSaving;

  /// Lưu đợt kiểm kê thành công.
  final bool saveSuccess;

  /// Thông tin đợt kiểm kê vừa tạo.
  final InventoryCountSaleSaveResult? savedResult;

  /// Chi tiết đợt kiểm kê đang được xem / sửa.
  final InventoryCountSaleDetail? detail;

  /// Đang tải chi tiết đợt kiểm kê.
  final bool isLoadingDetail;

  /// Đang xoá đợt kiểm kê.
  final bool isDeleting;

  /// Xoá đợt kiểm kê thành công.
  final bool deleteSuccess;

  /// Thông báo lỗi khi xoá đợt kiểm kê thất bại.
  final String? deleteError;

  /// Phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê.
  final InventoryCountSaleSheet? sheet;

  /// Toàn bộ sản phẩm của đợt kiểm kê (không lọc theo vị trí).
  ///
  /// Dùng làm nguồn đếm cho card "Vị trí sản phẩm" — số hiển thị luôn
  /// khớp với danh sách sản phẩm, không phụ thuộc bộ lọc vị trí đang áp dụng.
  final List<InventoryCountSaleSheetItem> allSheetItems;

  /// Sơ đồ vị trí kho (`SaleWarehouseLocation/get-all`) dùng để khớp mã tem
  /// quét chứa dãy/tầng/kệ (`HN.D.D2.T4.E4.3`) với ô `AddressBox` trong phiếu.
  final List<SaleLocationNode> warehouseLocations;

  /// Vị trí thực tế của từng sản phẩm trong kho, khoá theo `ProductSaleID`.
  ///
  /// Suy trực tiếp từ các dòng phiếu (`get-inventory-sheet` trả 1 dòng cho mỗi
  /// cặp `(ProductSaleID, LocationID)`), nên không gọi thêm API khi vào màn.
  /// Dùng để hiển thị "Vị trí khác" và tick sẵn toàn bộ vị trí cũ trong picker.
  final Map<int, List<SaleProductLocation>> productLocations;

  /// Id đợt kiểm kê đang xem — dùng để tải lại bảng sản phẩm theo vị trí.
  final int? sheetCountId;

  /// Tên vị trí đang chọn để lọc sản phẩm.
  ///
  /// `null` → không lọc theo vị trí; [kNoLocationFilter] → sản phẩm chưa có
  /// vị trí; [kAnyLocationFilter] → mọi sản phẩm có vị trí; giá trị khác →
  /// đúng vị trí đó.
  final String? locationFilter;

  /// Đang tải phiếu kiểm kê chi tiết.
  final bool isLoadingSheet;

  /// Đang tải lại phiếu kiểu silent (vd. sau khi lưu vị trí).
  ///
  /// Tab Sản phẩm vẫn hiện indicator khi cờ này bật; tab Vị trí thì không —
  /// giữ nguyên danh sách cũ tới khi dữ liệu mới về để đồng bộ.
  final bool isSilentReloadingSheet;

  /// Từ khoá đang tìm trong danh sách sản phẩm của phiếu.
  final String sheetKeyword;

  /// Bộ lọc sắp xếp đang áp dụng cho danh sách sản phẩm của phiếu.
  ///
  /// `null` = không lọc (hiển thị tất cả).
  final InventoryCheckSaleSheetFilter? sheetFilter;

  /// Id nhóm sản phẩm đang chọn ở tab "Nhóm SP".
  ///
  /// `null` = chưa chọn nhóm. Đây cũng là phạm vi cho tab vị trí và tab sản
  /// phẩm; [kUngroupedProductGroupId] là nhóm "Chưa phân nhóm".
  final int? sheetProductGroupId;

  /// Lưu kết quả kiểm kê thực tế thành công.
  final bool saveCountDetailsSuccess;

  /// Các dòng sản phẩm đã nhập kết quả kiểm kê nhưng chưa lưu lên server.
  ///
  /// Key là khoá duy nhất của dòng sản phẩm (xem
  /// [InventoryCountSaleSheetItem.stagedKey]) — không dùng `ID` dòng chi tiết vì
  /// API trả `ID = 0` cho mọi sản phẩm chưa từng được lưu kiểm kê.
  ///
  /// Giá trị ở đây được gửi lên API `save-count-details` khi người dùng bấm
  /// "Xác nhận đã kiểm vị trí".
  final Map<String, InventoryCountSaleStagedEdit> stagedCountEdits;

  /// Khoá của các dòng sản phẩm đã được quét mã trong phiếu (chưa lưu lên
  /// server).
  ///
  /// Dùng để hiển thị chip "Đã quét" trên card sản phẩm.
  final Set<String> scannedItemKeys;

  /// Đợt kiểm kê cần mở sau khi quét mã đợt (one-shot, UI điều hướng rồi
  /// reset về null để tránh mở lại).
  final InventoryCountSaleItem? openedCountFromScan;

  /// Thông báo khi quét mã đợt không tìm thấy đợt kiểm kê tương ứng.
  final String? scanCountMessage;

  /// Xác nhận hoàn thành / mở lại đợt kiểm kê thành công.
  final bool confirmCompleteSuccess;

  /// Thông báo thành công khi xác nhận hoàn thành / mở lại đợt kiểm kê.
  final String? confirmCompleteMessage;

  /// Thông báo lỗi khi xác nhận hoàn thành / mở lại đợt kiểm kê thất bại.
  final String? confirmCompleteError;

  const InventoryCheckSaleState({
    required super.status,
    super.message,
    this.items = const [],
    this.employees = const [],
    this.warehouses = const [],
    this.searchKeyword = '',
    this.employeeId,
    this.warehouseId,
    this.productGroupId,
    this.dateStart,
    this.dateEnd,
    this.generatedCode,
    this.isGeneratingCode = false,
    this.isSaving = false,
    this.saveSuccess = false,
    this.savedResult,
    this.detail,
    this.isLoadingDetail = false,
    this.isDeleting = false,
    this.deleteSuccess = false,
    this.deleteError,
    this.sheet,
    this.allSheetItems = const [],
    this.warehouseLocations = const [],
    this.productLocations = const {},
    this.sheetCountId,
    this.locationFilter,
    this.isLoadingSheet = false,
    this.isSilentReloadingSheet = false,
    this.sheetKeyword = '',
    this.sheetFilter,
    this.sheetProductGroupId,
    this.saveCountDetailsSuccess = false,
    this.stagedCountEdits = const {},
    this.scannedItemKeys = const {},
    this.openedCountFromScan,
    this.scanCountMessage,
    this.confirmCompleteSuccess = false,
    this.confirmCompleteMessage,
    this.confirmCompleteError,
  });

  /// Mặc định lọc trong tháng hiện tại.
  factory InventoryCheckSaleState.init() {
    final now = DateTime.now();
    return InventoryCheckSaleState(
      status: BaseStateStatus.init,
      dateStart: DateTime(now.year, now.month, 1),
      dateEnd: now,
    );
  }

  /// Nhân viên đang được chọn để lọc (null nếu không chọn).
  InventoryCheckSaleEmployee? get selectedEmployee {
    if (employeeId == null) return null;
    for (final employee in employees) {
      if (employee.id == employeeId) return employee;
    }
    return null;
  }

  /// Danh sách đợt kiểm kê sau khi áp dụng toàn bộ bộ lọc cục bộ
  /// (từ khoá, nhân viên kiểm kê, kho, nhóm sản phẩm).
  List<InventoryCountSaleItem> get visibleItems {
    final keyword = searchKeyword.toLowerCase();
    return items.where((item) {
      if (employeeId != null && item.employeeId != employeeId) return false;
      if (warehouseId != null && item.warehouseId != warehouseId) return false;
      // Đợt kiểm kê toàn kho ("Tất cả") có ProductGroupID null nên không khớp
      // khi đang lọc theo một nhóm cụ thể.
      if (productGroupId != null && item.productGroupId != productGroupId) {
        return false;
      }
      if (keyword.isEmpty) return true;
      return (item.code ?? '').toLowerCase().contains(keyword) ||
          (item.name ?? '').toLowerCase().contains(keyword) ||
          (item.employeeName ?? '').toLowerCase().contains(keyword) ||
          (item.employeeCode ?? '').toLowerCase().contains(keyword) ||
          (item.warehouseName ?? '').toLowerCase().contains(keyword) ||
          (item.note ?? '').toLowerCase().contains(keyword);
    }).toList();
  }

  /// Các vị trí đang có sản phẩm trong phiếu, gom theo tiền tố mã vị trí.
  ///
  /// Tổng hợp từ `AddressBox` của từng dòng sản phẩm (kho Sale không có API cây
  /// vị trí) vì đây mới là ô lưu trữ thực tế của sản phẩm; `LocationName` có
  /// thể rỗng dù sản phẩm đã nằm trong ô. Một dòng có thể nằm ở nhiều ô
  /// (`B2.1, F5.3`) nên được tính cho từng ô. Ví dụ `G1.2`, `G1.5` cùng vào
  /// nhóm `G1`; chạm vào nhóm mới expand ra từng vị trí con. Sản phẩm chưa có
  /// vị trí không nằm trong danh sách này (đã có ô riêng "Chưa có vị trí").
  List<InventorySheetLocationGroup> get sheetLocationGroups {
    final buckets = <String, List<InventoryCountSaleSheetItem>>{};
    for (final item in _productGroupScopedItems) {
      for (final name in locationBoxesOf(item)) {
        buckets.putIfAbsent(name, () => []).add(item);
      }
    }

    final groups = <String, List<InventorySheetLocationSale>>{};
    for (final entry in buckets.entries) {
      final key = _locationGroupKey(entry.key);
      groups
          .putIfAbsent(key, () => [])
          .add(
            InventorySheetLocationSale(
              name: entry.key,
              total: entry.value.length,
              counted: entry.value.where(isCounted).length,
              completed: entry.value.where((e) => e.isComplete).length,
              locationId: entry.value
                  .map((e) => e.locationId ?? 0)
                  .firstWhere((id) => id > 0, orElse: () => 0),
            ),
          );
    }

    final result = groups.entries.map((entry) {
      final locations = entry.value.toList()
        ..sort((a, b) => naturalCompare(a.name, b.name));
      return InventorySheetLocationGroup(
        key: entry.key,
        title: entry.key,
        locations: locations,
      );
    }).toList()..sort((a, b) => naturalCompare(a.title, b.title));

    return result;
  }

  /// Các nhóm sản phẩm trong phiếu, lấy từ `ProductGroupID` /
  /// `ProductGroupName` của từng dòng sản phẩm.
  ///
  /// Dùng cho tab đầu tiên của màn chi tiết: người kiểm kê chọn nhóm trước,
  /// sau đó mới thấy vị trí của nhóm đó. Sắp xếp theo tên tự nhiên; dòng không
  /// có nhóm (id 0 / tên rỗng) được gom vào 1 nhóm "Chưa phân nhóm" ở cuối với
  /// id giả [kUngroupedProductGroupId].
  List<InventorySheetProductGroupSale> get sheetProductGroups {
    final buckets = <int, List<InventoryCountSaleSheetItem>>{};
    final names = <int, String>{};

    for (final item in allSheetItems) {
      final rawId = item.productGroupRtcId;
      final name = (item.productGroupName ?? '').trim();
      final isUngrouped = rawId == null || rawId == 0 || name.isEmpty;
      final id = isUngrouped ? kUngroupedProductGroupId : rawId;

      names[id] = isUngrouped ? 'Chưa phân nhóm' : name;
      buckets.putIfAbsent(id, () => []).add(item);
    }

    return buckets.entries
        .map(
          (entry) => InventorySheetProductGroupSale(
            id: entry.key,
            name: names[entry.key]!,
            total: entry.value.length,
            counted: entry.value.where(isCounted).length,
          ),
        )
        .toList()
      ..sort((a, b) {
        // Nhóm "Chưa phân nhóm" luôn nằm cuối.
        if (a.id == kUngroupedProductGroupId ||
            b.id == kUngroupedProductGroupId) {
          if (a.id == b.id) return naturalCompare(a.name, b.name);
          return a.id == kUngroupedProductGroupId ? 1 : -1;
        }
        return naturalCompare(a.name, b.name);
      });
  }

  /// Nhóm sản phẩm đang chọn trên tab đầu tiên (null = chưa chọn).
  InventorySheetProductGroupSale? get selectedProductGroup {
    final id = sheetProductGroupId;
    if (id == null) return null;
    for (final group in sheetProductGroups) {
      if (group.id == id) return group;
    }
    return null;
  }

  /// Sản phẩm thuộc nhóm sản phẩm đang chọn.
  ///
  /// Không chọn nhóm → giữ nguyên toàn bộ sản phẩm (dùng cho các số liệu tổng
  /// của phiếu); đã chọn → chỉ lấy dòng của nhóm đó, làm phạm vi cho cả cây vị
  /// trí lẫn danh sách sản phẩm.
  /// Kiểm tra một dòng sản phẩm có thuộc nhóm sản phẩm đang chọn hay không.
  bool isInSelectedProductGroup(InventoryCountSaleSheetItem item) {
    final groupId = sheetProductGroupId;
    if (groupId == null) return true;
    if (groupId == kUngroupedProductGroupId) {
      return item.productGroupRtcId == null ||
          item.productGroupRtcId == 0 ||
          (item.productGroupName ?? '').trim().isEmpty;
    }
    return item.productGroupRtcId == groupId;
  }

  List<InventoryCountSaleSheetItem> get _productGroupScopedItems =>
      allSheetItems.where(isInSelectedProductGroup).toList();

  /// Tiền tố nhóm của một tên vị trí: phần chữ + số đầu tiên (`G1.5` → `G1`,
  /// `P3.1` → `P3`, `CỬA 7` → `CỬA 7`). Tên không có số thì lấy cụm chữ đầu.
  static String _locationGroupKey(String name) {
    final match = RegExp(r'^([A-Za-zÀ-ỹ]+)\s*(\d+)?').firstMatch(name.trim());
    if (match == null) return name.trim();
    return match.group(0)!.trim();
  }

  /// Số sản phẩm thuộc phạm vi đang xem (nhóm sản phẩm đang chọn).
  int get scopedTotalItems => _productGroupScopedItems.length;

  /// Số sản phẩm đã kiểm trong phạm vi đang xem.
  ///
  /// Gộp cả kết quả đã lưu trên server lẫn nháp trong phiếu (xem
  /// [stagedCountEdits]) nên số liệu cập nhật ngay khi người dùng đếm.
  int get scopedCountedItems =>
      _productGroupScopedItems.where(isCounted).length;

  /// Tổng tồn hiển thị của phiếu (`TotalQuantityLastActual`).
  ///
  /// Dùng cho dòng "Tổng SP - Tổng tồn" ở tab nhóm sản phẩm / tab vị trí —
  /// cùng nguồn với ô "Tổng tồn" trên từng dòng phiếu.
  ///
  /// Chỉ cộng 1 lần cho mỗi sản phẩm (`ProductSaleID`): cùng 1 sản phẩm ở
  /// nhiều vị trí có nhiều dòng phiếu nhưng mỗi dòng đều mang
  /// `TotalQuantityLastActual` của cả sản phẩm, cộng theo dòng sẽ tính
  /// trùng (ví dụ SP tồn 100 ở 3 vị trí → 300 thay vì 100).
  double get sheetStockTotal {
    final seenProductIds = <int>{};
    var sum = 0.0;
    for (final item in allSheetItems) {
      final productId = item.productSaleId;
      if (productId != null &&
          productId != 0 &&
          !seenProductIds.add(productId)) {
        continue;
      }
      sum += item.totalQuantityLastActual ?? 0;
    }
    return sum;
  }

  /// Tổng số sản phẩm của cả phiếu (không phụ thuộc nhóm đang chọn).
  int get sheetTotalItems => allSheetItems.length;

  /// Số sản phẩm chưa có vị trí (`AddressBox` rỗng) trong phạm vi đang xem.
  int get scopedNoLocationItems =>
      _productGroupScopedItems.where((item) => !_hasLocation(item)).length;

  /// Các sản phẩm đã kiểm / đã hoàn thành ở ít nhất 1 vị trí thật.
  ///
  /// Server lưu kết quả kiểm kê theo `ProductSaleID` nên cờ
  /// `HasCounted` / `IsComplete` của dòng ở vị trí thật rò sang dòng
  /// trùng chưa có vị trí (`LocationID = 0`) của cùng sản phẩm (xem ghi
  /// chú ở [differenceOf]). Dùng tập này để không tính nhầm các dòng
  /// chưa có vị trí đó là đã kiểm / đã hoàn thành.
  Set<int> get _productIdsCountedAtLocation {
    final ids = <int>{};
    for (final item in allSheetItems) {
      final productId = item.productSaleId;
      if (productId == null || productId == 0) continue;
      if (_hasLocation(item) && (item.hasCounted || item.isComplete)) {
        ids.add(productId);
      }
    }
    return ids;
  }

  /// Số sản phẩm chưa có vị trí đã kiểm trong phạm vi đang xem.
  ///
  /// Loại các sản phẩm đã kiểm ở vị trí thật: dòng chưa có vị trí của
  /// những sản phẩm này chỉ là dòng trùng mang cờ đã kiểm rò từ vị trí
  /// thật, không phải sản phẩm được kiểm tại "chưa có vị trí".
  int get scopedNoLocationCountedItems {
    final countedAtLocation = _productIdsCountedAtLocation;
    return _productGroupScopedItems.where((item) {
      if (_hasLocation(item) || !isCounted(item)) return false;
      final productId = item.productSaleId;
      return productId == null ||
          productId == 0 ||
          !countedAtLocation.contains(productId);
    }).length;
  }

  /// Số dòng đã xác nhận hoàn thành (`IsComplete = true`) trong phạm vi đang xem.
  int get scopedCompletedItems =>
      _productGroupScopedItems.where((e) => e.isComplete).length;

  /// Số dòng chưa có vị trí đã hoàn thành trong phạm vi đang xem.
  ///
  /// Loại các sản phẩm đã hoàn thành ở vị trí thật (xem
  /// [_productIdsCountedAtLocation]) vì cờ `IsComplete` của chúng rò
  /// sang dòng chưa có vị trí trùng cùng sản phẩm.
  int get scopedNoLocationCompletedItems {
    final countedAtLocation = _productIdsCountedAtLocation;
    return _productGroupScopedItems.where((item) {
      if (_hasLocation(item) || !item.isComplete) return false;
      final productId = item.productSaleId;
      return productId == null ||
          productId == 0 ||
          !countedAtLocation.contains(productId);
    }).length;
  }

  /// Sản phẩm trong phạm vi đang xem (lọc theo từ khoá, nhóm sản phẩm, vị trí)
  /// — chưa áp dụng bộ lọc trạng thái kiểm kê.
  ///
  /// Giữ nguyên thứ tự API trả về — không sắp xếp lại.
  List<InventoryCountSaleSheetItem> get _scopedSheetItems {
    final items = _productGroupScopedItems;
    final keyword = sheetKeyword.toLowerCase().trim();
    final location = locationFilter;

    return items.where((item) {
      if (location == kNoLocationFilter) {
        if (_hasLocation(item)) return false;
      } else if (location == kAnyLocationFilter) {
        if (!_hasLocation(item)) return false;
      } else if (location != null) {
        // Vị trí trên cây là 1 ô trong `AddressBox` → dòng thuộc ô đó là khớp.
        if (!locationBoxesOf(item).contains(location)) return false;
      }
      if (keyword.isEmpty) return true;
      return _matchesSheetKeyword(item, keyword);
    }).toList();
  }

  /// Sản phẩm trong phiếu sau khi lọc theo từ khoá (mã sản phẩm, mã nội bộ,
  /// tên sản phẩm, vị trí kho, nhóm sản phẩm) và bộ lọc trạng thái đang chọn.
  ///
  /// Sản phẩm vừa quét được đưa lên đầu danh sách (theo thứ tự quét mới nhất
  /// trước) để người dùng thấy ngay kết quả vừa đếm; phần còn lại giữ nguyên
  /// thứ tự API trả về.
  List<InventoryCountSaleSheetItem> get visibleSheetItems {
    final items = _scopedSheetItems.where(_matchSheetFilter).toList();
    if (!items.any((item) => isScanned(item))) return items;

    // Giữ thứ tự quét: quét sau nằm trước. `scannedItemKeys` là Set nên
    // thứ tự chèn được bảo toàn, đảo lại để mới nhất lên đầu.
    final scanOrder = scannedItemKeys.toList().reversed.toList();
    final rank = <String, int>{
      for (var i = 0; i < scanOrder.length; i++) scanOrder[i]: i,
    };

    final sorted = List<InventoryCountSaleSheetItem>.of(items);
    sorted.sort((a, b) {
      final rankA = rank[a.stagedKey];
      final rankB = rank[b.stagedKey];
      if (rankA == null && rankB == null) return 0;
      if (rankA == null) return 1;
      if (rankB == null) return -1;
      return rankA.compareTo(rankB);
    });
    return sorted;
  }

  /// Tổng số sản phẩm trong phạm vi đang xem (bỏ qua bộ lọc trạng thái).
  int get scopedItemCount => _scopedSheetItems.length;

  /// Tổng lượng chênh lệch (cộng dồn giá trị tuyệt đối) trong phạm vi đang xem.
  ///
  /// Dùng làm mẫu số khi hiển thị số liệu cho bộ lọc "Chênh lệch".
  double get scopedDifferenceQuantity => _scopedSheetItems.fold(0, (sum, item) {
    final difference = differenceOf(item);
    if (difference == null || difference == 0) return sum;
    return sum + difference.abs();
  });

  /// Số sản phẩm đã xử lý trong danh sách đang lọc theo trạng thái.
  ///
  /// Tính cả dòng đã quét (còn trong nháp) để tiêu đề như "(0/10)" cập nhật
  /// ngay khi quét, dù server chưa lưu kết quả.
  int get filteredCountedCount => visibleSheetItems
      .where((item) => isCounted(item) || isScanned(item))
      .length;

  /// Số dòng chênh lệch đã được đối chiếu trong danh sách đang lọc.
  ///
  /// Dùng làm tử số cho bộ lọc "Chênh lệch".
  int get filteredCountedDifferenceCount =>
      visibleSheetItems.where(isCounted).length;

  /// Số lượng sản phẩm ứng với từng trạng thái kiểm kê trong phạm vi đang xem.
  ///
  /// Dùng để hiển thị số lượng cạnh nhãn trong sheet bộ lọc — người dùng thấy
  /// được ngay mỗi trạng thái có bao nhiêu sản phẩm. Nhóm "Chưa kiểm" được tách
  /// thêm theo tồn kho: mã có tồn và mã không có tồn.
  Map<InventoryCheckSaleSheetFilter, int> get scopedFilterCounts {
    final items = _scopedSheetItems;
    final notCountedItems = items.where((item) => !isCounted(item)).toList();
    return {
      InventoryCheckSaleSheetFilter.all: items.length,
      InventoryCheckSaleSheetFilter.counted: items.where(isCounted).length,
      InventoryCheckSaleSheetFilter.notCounted: notCountedItems.length,
      InventoryCheckSaleSheetFilter.notCountedInStock: notCountedItems
          .where(hasStock)
          .length,
      InventoryCheckSaleSheetFilter.notCountedOutStock: notCountedItems
          .where((item) => !hasStock(item))
          .length,
      InventoryCheckSaleSheetFilter.difference: items.where((item) {
        final difference = differenceOf(item);
        return difference != null && difference != 0;
      }).length,
    };
  }

  /// Sản phẩm của dòng này còn tồn thực tế hay không
  /// (`InventoryQuantity > 0`).
  ///
  /// Dùng tách nhóm "Chưa kiểm" thành mã có tồn (cần đếm) và mã không có tồn
  /// (chỉ cần xác nhận).
  static bool hasStock(InventoryCountSaleSheetItem item) => item.hasTotalStock;

  /// Dòng sản phẩm đã được quét mã hay chưa.
  bool isScanned(InventoryCountSaleSheetItem item) {
    return scannedItemKeys.contains(item.stagedKey);
  }

  /// Nháp kiểm kê thuộc phạm vi vị trí đang xem.
  ///
  /// Chỉ gồm nháp của các dòng nằm trong nhóm sản phẩm đang chọn và khớp
  /// [locationFilter] (vị trí cụ thể / "Chưa có vị trí" / "Tất cả vị trí").
  /// Dùng cho nút "Xác nhận đã kiểm vị trí" để xác nhận ở vị trí nào chỉ gửi
  /// kết quả của vị trí đó, không gửi kèm nháp của vị trí khác.
  List<InventoryCountSaleStagedEdit> get scopedStagedCountEdits {
    if (stagedCountEdits.isEmpty) return const [];

    final location = locationFilter;
    bool inScope(InventoryCountSaleSheetItem item) {
      if (!isInSelectedProductGroup(item)) return false;
      if (location == kNoLocationFilter) return !_hasLocation(item);
      if (location == kAnyLocationFilter) return _hasLocation(item);
      if (location == null) return true;
      return locationBoxesOf(item).contains(location);
    }

    final scopedKeys = <String>{
      for (final item in allSheetItems)
        if (inScope(item) &&
            stagedCountEdits[item.stagedKey]?.hasQuantity != false)
          item.stagedKey,
    };

    return stagedCountEdits.values
        .where((edit) => scopedKeys.contains(edit.rowKey))
        .toList();
  }

  bool isCounted(InventoryCountSaleSheetItem item) => item.hasCounted;

  /// Bộ lọc trạng thái nên áp dụng khi chuyển sang tab sản phẩm của [location].
  ///
  /// Vị trí đã xong (mọi dòng đều đã kiểm hoặc đã chốt hoàn thành, cùng tiêu
  /// chí chip "Xong" ở tab vị trí) thì mở tab sản phẩm với bộ lọc "Đã kiểm"
  /// để xem lại kết quả vừa đếm; vị trí chưa xong giữ mặc định "Chưa kiểm".
  /// [location] dùng cùng giá trị với [locationFilter] (`null` = toàn bộ
  /// phiếu trong nhóm, [kNoLocationFilter] = chưa có vị trí,
  /// [kAnyLocationFilter] = mọi vị trí đã gán, còn lại là tên ô cụ thể).
  /// Vị trí rỗng (không có dòng nào) coi như chưa xong.
  InventoryCheckSaleSheetFilter sheetFilterForLocation(String? location) {
    final bool isCompleted;
    if (location == kNoLocationFilter) {
      // Dùng số liệu đã loại dòng trùng rò cờ từ vị trí thật (xem
      // [scopedNoLocationCountedItems]) thay vì đếm trực tiếp các dòng.
      isCompleted =
          scopedNoLocationItems > 0 &&
          (scopedNoLocationCompletedItems >= scopedNoLocationItems ||
              scopedNoLocationCountedItems >= scopedNoLocationItems);
    } else {
      final items = _productGroupScopedItems.where((item) {
        if (location == null) return true;
        if (location == kAnyLocationFilter) return _hasLocation(item);
        return locationBoxesOf(item).contains(location);
      }).toList();
      isCompleted =
          items.isNotEmpty &&
          items.every((item) => isCounted(item) || item.isComplete);
    }
    return isCompleted
        ? InventoryCheckSaleSheetFilter.counted
        : InventoryCheckSaleSheetFilter.defaultFilter;
  }

  /// Dòng sản phẩm có vị trí kho hay không.
  ///
  /// Dựa trên ô lưu trữ thực tế (xem [locationBoxesOf]): ưu tiên `AddressBox`,
  /// dự phòng `LocationName` khi `AddressBox` rỗng.
  static bool _hasLocation(InventoryCountSaleSheetItem item) {
    return locationBoxesOf(item).isNotEmpty;
  }

  /// Các ô lưu trữ của một dòng sản phẩm, lấy nguyên chuỗi `AddressBox`.
  ///
  /// Không cắt chuỗi: `AddressBox` chứa cả mã ô lẫn mô tả (`G1.0\n\nKE GÓC`)
  /// và dấu phẩy không nhất quán (khi là nhiều ô `B2.1, F5.3`, khi là mô tả
  /// `G2.1\n\nSENSOR, RƠ LE`), nên tách theo dấu phẩy sẽ làm mất phần mô tả và
  /// sinh nhiều dòng trùng mã (`G1.0` xuất hiện 2 lần).
  ///
  /// Chỉ chuẩn hoá khoảng trắng (gộp `\n`, tab, khoảng trắng thừa thành 1 dấu
  /// cách) để `G1.0\n\nKE GÓC` và `G1.0\nKE GÓC` là cùng một vị trí. Chuỗi
  /// rỗng / chỉ có dấu chấm thì coi như chưa có vị trí.
  ///
  /// `AddressBox` rỗng thì mới dùng `LocationName` làm nguồn dự phòng: có sản
  /// phẩm đã nằm trong ô (`T2.1\n\nBƠM MỠ, LÒ XO`) nhưng API chỉ trả vị trí ở
  /// `LocationName`, nếu bỏ qua thì sản phẩm đó bị xếp nhầm vào "Chưa có vị trí".
  /// Tách `AddressBox` / `LocationName` thành các ô vị trí riêng.
  ///
  /// Một dòng có thể nằm ở nhiều ô (`E4.4, E4.3, E4.2`, `E4.4 E4.3 E4.2`,
  /// xuống dòng hoặc `;`). Mỗi ô trả về là 1 mục độc lập để tab vị trí,
  /// bộ lọc và sơ đồ không gộp cả chuỗi thành 1 "vị trí đang kiểm".
  /// Mô tả đi kèm mã ô (vd `G1.1 ỐC`) được giữ nguyên trong ô đó.
  static List<String> locationBoxesOf(InventoryCountSaleSheetItem item) {
    final raw = normalizeLocationName(item.addressBox).isNotEmpty
        ? item.addressBox
        : item.locationName;
    final text = normalizeLocationName(raw);
    if (text.isEmpty) return const [];

    final parts = <String>[];
    for (final chunk in text.split(RegExp(r'[,;\n]+'))) {
      final trimmed = chunk.trim();
      if (trimmed.isEmpty) continue;
      // Tách trường hợp nhiều mã ô consecutive cách nhau bằng dấu cách,
      // vd "E4.4 E4.3 E4.2" (mã ô dạng chữ + số + ".", "ỐC" không khớp nên
      // vẫn nằm lại với ô trước đó).
      final matches = RegExp(
        r'[A-Za-z]+\d+(?:\.[A-Za-z0-9]+)*(?=\s|$)',
      ).allMatches(trimmed).toList();
      final codeStarts = {
        for (final m in matches)
          if (m.start > 0 && trimmed[m.start - 1] == ' ') m.start,
      };
      if (codeStarts.isEmpty) {
        parts.add(trimmed);
        continue;
      }
      final bounds = [0, ...codeStarts, trimmed.length];
      for (var i = 0; i < bounds.length - 1; i++) {
        final segment = trimmed.substring(bounds[i], bounds[i + 1]).trim();
        if (segment.isNotEmpty) parts.add(segment);
      }
    }
    return parts.isEmpty ? [text] : parts;
  }

  /// Vị trí hiện tại của một dòng sản phẩm trên phiếu.
  ///
  /// Nếu đang kiểm ở một vị trí cụ thể ([locationFilter]) và sản phẩm có ô
  /// đó thì ô đang kiểm là vị trí hiện tại (vd. đang kiểm `E4.2` thì hiện
  /// `E4.2`, không phải ô đầu tiên `E4.4` trong `AddressBox`). Ngược lại lấy
  /// ô đầu tiên của `AddressBox`, dự phòng `LocationName`.
  String? displayLocationOf(InventoryCountSaleSheetItem item) {
    final boxes = locationBoxesOf(item);
    if (boxes.isEmpty) return null;

    final filter = locationFilter;
    if (filter != null &&
        filter != kAnyLocationFilter &&
        filter != kNoLocationFilter) {
      for (final box in boxes) {
        if (box == filter) return box;
      }
    }
    return boxes.first;
  }

  /// Trích mã ô ngắn từ tên/đường dẫn vị trí (vd `Kho Dự án > ... > Kệ E4.1`
  /// → `E4.1`, `E4.2` → `E4.2`) để "Vị trí khác" luôn hiển thị gọn, khử
  /// trùng được giữa `AddressBox` và `LocationName`, và so sánh vị trí chính xác.
  static String normalizeLocationCellCode(String raw) {
    final text = normalizeLocationName(raw);
    if (text.isEmpty) return '';
    final matches = RegExp(
      r'[A-Za-z]+\d+(?:\.[A-Za-z0-9]+)*',
    ).allMatches(text).toList();
    return matches.isEmpty ? text : matches.last.group(0)!.toUpperCase();
  }

  /// Các vị trí khác đang có của sản phẩm: gom mọi ô của cùng `ProductSaleID`
  /// trong phiếu, chuẩn hoá về mã ô ngắn và loại trùng / loại ô hiện tại.
  /// Không gọi thêm API.
  List<String> displayOtherLocationsOf(InventoryCountSaleSheetItem item) {
    final current = normalizeLocationCellCode(displayLocationOf(item) ?? '');
    final others = <String>[];
    void add(String raw) {
      final text = normalizeLocationCellCode(raw);
      if (text.isNotEmpty && text != current && !others.contains(text)) {
        others.add(text);
      }
    }

    final productId = item.productSaleId;
    if (productId != null && productId > 0) {
      for (final row in allSheetItems) {
        if (row.productSaleId != productId) continue;
        for (final box in locationBoxesOf(row)) {
          add(box);
        }
      }
    } else {
      for (final box in locationBoxesOf(item)) {
        add(box);
      }
    }

    final stagedEdit = stagedCountEdits[item.stagedKey];
    final confirmedEdit = stagedEdit?.hasPickedLocations == true
        ? stagedEdit!
        : null;
    if (confirmedEdit != null) {
      // Đã xác nhận picker → danh sách ô cuối cùng là nguồn duy nhất,
      // ô đã bỏ tick không được hiển thị lại dù phiếu chưa tải lại.
      others.clear();
      for (final label in confirmedEdit.pickedLocationLabels) {
        add(label.split('›').last.trim());
      }
    }
    return others;
  }

  /// Ghi chú hiển thị của một dòng sản phẩm (null = không có ghi chú).
  ///
  /// Ưu tiên ghi chú vừa nhập trong nháp (bottom sheet), sau đó tới ghi chú
  /// server trả về trong phiếu. Nháp đứng trước vì đó là nội dung người dùng
  /// vừa sửa nhưng phiếu chưa tải lại.
  String? displayNoteOf(InventoryCountSaleSheetItem item) {
    final staged = (stagedCountEdits[item.stagedKey]?.note ?? '').trim();
    if (staged.isNotEmpty) return staged;
    final server = (item.note ?? '').trim();
    return server.isEmpty ? null : server;
  }

  /// Chuẩn hoá 1 chuỗi vị trí: gộp mọi khoảng trắng về 1 dấu cách và bỏ khoảng
  /// trắng đầu / cuối. Trả về chuỗi rỗng với giá trị rỗng hoặc `.`.
  static String normalizeLocationName(String? raw) {
    final text = (raw ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
    if (text.isEmpty || text == '.') return '';
    return text;
  }

  /// So khớp từ khoá với một dòng sản phẩm.
  ///
  /// Dùng đúng bộ trường mà API `get-inventory-sheet` hỗ trợ lọc:
  /// `ProductCode`, `ProductName`, `ProductNewCode`, `Maker`, `AddressBox`,
  /// `LocationName`, `ProductGroupName`, `ProjectCodeUnexported`.
  /// So khớp từ khoá với một dòng sản phẩm.
  ///
  /// Ưu tiên đúng 3 trường người dùng hay tìm: mã sản phẩm gốc (`ProductCode`),
  /// mã nội bộ / mã mới (`ProductNewCode`) và tên sản phẩm. Các trường còn lại
  /// (hãng, vị trí, nhóm, mã dự án chưa xuất) vẫn được so khớp để không mất khả
  /// năng lọc cũ — `keyword` phía server không tìm theo mã dự án (MD mục
  /// 3.1.1) nên mobile tự lọc theo `ProjectCodeUnexported` tại đây.
  static bool _matchesSheetKeyword(
    InventoryCountSaleSheetItem item,
    String keyword,
  ) {
    return (item.productCode ?? '').toLowerCase().contains(keyword) ||
        (item.productNewCode ?? '').toLowerCase().contains(keyword) ||
        (item.productName ?? '').toLowerCase().contains(keyword) ||
        (item.maker ?? '').toLowerCase().contains(keyword) ||
        (item.addressBox ?? '').toLowerCase().contains(keyword) ||
        (item.locationName ?? '').toLowerCase().contains(keyword) ||
        (item.productGroupName ?? '').toLowerCase().contains(keyword) ||
        (item.projectCodeUnexported ?? '').toLowerCase().contains(keyword);
  }

  /// Kiểm tra một dòng sản phẩm có khớp bộ lọc sắp xếp đang chọn hay không.
  bool _matchSheetFilter(InventoryCountSaleSheetItem item) {
    switch (sheetFilter) {
      case null:
      case InventoryCheckSaleSheetFilter.all:
        return true;
      case InventoryCheckSaleSheetFilter.counted:
        return isCounted(item);
      case InventoryCheckSaleSheetFilter.notCounted:
        return !isCounted(item);
      case InventoryCheckSaleSheetFilter.notCountedInStock:
        return !isCounted(item) && hasStock(item);
      case InventoryCheckSaleSheetFilter.notCountedOutStock:
        return !isCounted(item) && !hasStock(item);
      case InventoryCheckSaleSheetFilter.difference:
        final difference = differenceOf(item);
        return difference != null && difference != 0;
    }
  }

  /// Chênh lệch hiển thị của một dòng sản phẩm.
  ///
  /// Nếu dòng đã nhập số lượng thực tế trong nháp thì tính chênh lệch theo số
  /// lượng vừa nhập, ngược lại lấy chênh lệch do server trả về.
  double? differenceOf(InventoryCountSaleSheetItem item) {
    final staged = stagedCountEdits[item.stagedKey];
    if (staged != null && staged.hasQuantity) {
      return staged.quantityActual - item.expectedQuantity;
    }
    // Chưa kiểm và không có nháp thì không lấy chênh lệch server trả về:
    // server chỉ lưu một kết quả theo ProductSaleID nên số của ô đã kiểm
    // sẽ rò sang ô chưa kiểm (hiện "Khớp"/0 dù ô này chưa kiểm gì).
    if (!isCounted(item)) return null;
    return item.difference;
  }

  @override
  List get props => [
    status,
    message,
    items,
    employees,
    warehouses,
    searchKeyword,
    employeeId,
    warehouseId,
    productGroupId,
    dateStart,
    dateEnd,
    generatedCode,
    isGeneratingCode,
    isSaving,
    saveSuccess,
    savedResult,
    detail,
    isLoadingDetail,
    isDeleting,
    deleteSuccess,
    deleteError,
    sheet,
    allSheetItems,
    warehouseLocations,
    sheetCountId,
    locationFilter,
    isLoadingSheet,
    isSilentReloadingSheet,
    sheetKeyword,
    sheetFilter,
    sheetProductGroupId,
    saveCountDetailsSuccess,
    stagedCountEdits,
    scannedItemKeys,
    openedCountFromScan,
    scanCountMessage,
    confirmCompleteSuccess,
    confirmCompleteMessage,
    confirmCompleteError,
  ];
}
