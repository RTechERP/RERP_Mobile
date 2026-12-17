import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_check_model.freezed.dart';
part 'inventory_check_model.g.dart';

/// Nhân viên có thể được giao để kiểm kê.
///
/// Trả về từ API `GET /WarehouseInventoryCount/get-employees`.
@freezed
class InventoryCheckEmployee with _$InventoryCheckEmployee {
  const factory InventoryCheckEmployee({
    /// Id nhân viên (khớp với `EmployeeID` của đợt kiểm kê).
    @JsonKey(name: 'ID') int? id,

    /// Mã nhân viên (vd. `R0316`).
    @JsonKey(name: 'Code') String? code,

    /// Họ tên nhân viên.
    @JsonKey(name: 'FullName') String? fullName,
  }) = _InventoryCheckEmployee;

  factory InventoryCheckEmployee.fromJson(Map<String, dynamic> json) =>
      _$InventoryCheckEmployeeFromJson(json);
}

/// Một đợt kiểm kê kho.
///
/// Trả về từ API `GET /WarehouseInventoryCount/get-all`.
@freezed
class InventoryCountItem with _$InventoryCountItem {
  const factory InventoryCountItem({
    @JsonKey(name: 'ID') int? id,

    /// Mã đợt kiểm kê (vd. `KiemKe_20261018_01`).
    @JsonKey(name: 'Code') String? code,

    /// Tên đợt kiểm kê (vd. `Đợt kiểm kê ngày 18/10/2026`).
    @JsonKey(name: 'Name') String? name,

    /// Id kho thực hiện kiểm kê (1 = Kho Demo, 2 = Kho Modula, 3 = Kho AGV).
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Tên kho.
    @JsonKey(name: 'WarehouseName') String? warehouseName,

    /// Id nhân viên kiểm kê.
    @JsonKey(name: 'EmployeeID') int? employeeId,

    /// Họ tên nhân viên kiểm kê.
    @JsonKey(name: 'EmployeeName') String? employeeName,

    /// Mã nhân viên kiểm kê.
    @JsonKey(name: 'EmployeeCode') String? employeeCode,

    /// Thời điểm kiểm kê (ISO `yyyy-MM-ddTHH:mm:ss`).
    @JsonKey(name: 'DateCount') String? dateCount,

    /// Ghi chú của đợt kiểm kê.
    @JsonKey(name: 'Note') String? note,

    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,

    /// Đợt kiểm kê đã hoàn thành hay chưa.
    @JsonKey(name: 'IsComplete') bool? isComplete,

    /// Tổng số sản phẩm đã kiểm kê.
    @JsonKey(name: 'TotalItems') int? totalItems,
  }) = _InventoryCountItem;

  factory InventoryCountItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountItemFromJson(json);
}

/// Payload gửi API `POST /WarehouseInventoryCount/save-data` — tạo đợt
/// kiểm kê mới.
///
/// `DateCount` gửi theo chuẩn ISO (`yyyy-MM-ddTHH:mm:ss.SSSZ`).
@freezed
class InventoryCountSavePayload with _$InventoryCountSavePayload {
  const factory InventoryCountSavePayload({
    /// Id đợt kiểm kê — 0 khi tạo mới.
    @JsonKey(name: 'ID') @Default(0) int id,

    /// Mã đợt kiểm kê (sinh từ API `generate-code`).
    @JsonKey(name: 'Code') required String code,

    /// Tên đợt kiểm kê.
    @JsonKey(name: 'Name') required String name,

    /// Id kho thực hiện kiểm kê (1 = Kho Demo, 2 = Kho Modula, 3 = Kho AGV).
    @JsonKey(name: 'WarehouseID') required int warehouseId,

    /// Id nhân viên kiểm kê.
    @JsonKey(name: 'EmployeeID') required int employeeId,

    /// Thời điểm kiểm kê (ISO).
    @JsonKey(name: 'DateCount') required String dateCount,

    /// Ghi chú của đợt kiểm kê.
    @JsonKey(name: 'Note') String? note,

    /// Đợt kiểm kê đã hoàn thành hay chưa.
    @JsonKey(name: 'IsComplete') @Default(false) bool isComplete,
  }) = _InventoryCountSavePayload;

  factory InventoryCountSavePayload.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSavePayloadFromJson(json);
}

/// Kết quả trả về từ API `POST /WarehouseInventoryCount/save-data`.
///
/// Server bọc trong `{ "message": ..., "data": { ... } }`, phần `data` là
/// thông tin đợt kiểm kê vừa tạo (chưa có `WarehouseName` / `EmployeeName`
/// vì server không trả kèm).
@freezed
class InventoryCountSaveResult with _$InventoryCountSaveResult {
  const factory InventoryCountSaveResult({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'WarehouseID') int? warehouseId,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'DateCount') String? dateCount,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'IsComplete') bool? isComplete,
  }) = _InventoryCountSaveResult;

  factory InventoryCountSaveResult.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaveResultFromJson(json);
}

/// Chi tiết một đợt kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCount/get-by-id?id=X`.
///
/// Dùng để fill sẵn form ở màn chỉnh sửa đợt kiểm kê.
@freezed
class InventoryCountDetail with _$InventoryCountDetail {
  const factory InventoryCountDetail({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'WarehouseID') int? warehouseId,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'DateCount') String? dateCount,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'IsComplete') bool? isComplete,
  }) = _InventoryCountDetail;

  factory InventoryCountDetail.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountDetailFromJson(json);
}

/// Phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCount/get-inventory-sheet?countId=X`.
///
/// [master] là thông tin đợt kiểm kê, [items] là các dòng sản phẩm kiểm kê.
@freezed
class InventoryCountSheet with _$InventoryCountSheet {
  const factory InventoryCountSheet({
    /// Thông tin đợt kiểm kê.
    @JsonKey(name: 'Master') InventoryCountSheetMaster? master,

    /// Danh sách sản phẩm đã kiểm kê.
    @JsonKey(name: 'Items') @Default([]) List<InventoryCountSheetItem> items,
  }) = _InventoryCountSheet;

  factory InventoryCountSheet.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSheetFromJson(json);
}

/// Thông tin đợt kiểm kê trong phiếu (`Master` của API get-inventory-sheet).
@freezed
class InventoryCountSheetMaster with _$InventoryCountSheetMaster {
  const factory InventoryCountSheetMaster({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'WarehouseID') int? warehouseId,
    @JsonKey(name: 'WarehouseName') String? warehouseName,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'EmployeeName') String? employeeName,
    @JsonKey(name: 'EmployeeCode') String? employeeCode,
    @JsonKey(name: 'DateCount') String? dateCount,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'IsComplete') bool? isComplete,
  }) = _InventoryCountSheetMaster;

  factory InventoryCountSheetMaster.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSheetMasterFromJson(json);
}

/// Nhóm sản phẩm RTC trong kho.
///
/// Trả về từ API
/// `GET /ProductRTC/product-group-rtc-new?warehouseId=1&isDeleted=false&isVisible=false&warehouseType=1`.
@freezed
class InventoryProductGroupRtc with _$InventoryProductGroupRtc {
  const factory InventoryProductGroupRtc({
    @JsonKey(name: 'ID') int? id,

    /// Mã nhóm sản phẩm (vd. `N30`).
    @JsonKey(name: 'ProductGroupNo') String? groupNo,

    /// Tên nhóm sản phẩm (vd. `CAMERA CARD`).
    @JsonKey(name: 'ProductGroupName') String? groupName,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'NumberOrder') int? numberOrder,

    /// Id kho chứa nhóm sản phẩm.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Loại kho (1 = kho demo).
    @JsonKey(name: 'WarehouseType') int? warehouseType,

    /// Nhóm đã bị xoá hay chưa.
    @JsonKey(name: 'IsDeleted') @Default(false) bool isDeleted,
  }) = _InventoryProductGroupRtc;

  factory InventoryProductGroupRtc.fromJson(Map<String, dynamic> json) =>
      _$InventoryProductGroupRtcFromJson(json);
}

/// Một dòng sản phẩm trong phiếu kiểm kê.
@freezed
class InventoryCountSheetItem with _$InventoryCountSheetItem {
  const factory InventoryCountSheetItem({
    @JsonKey(name: 'ID') int? id,

    /// Id đợt kiểm kê cha.
    @JsonKey(name: 'WarehouseInventoryCountID') int? warehouseInventoryCountId,

    /// Id sản phẩm (theo hệ thống RTC).
    @JsonKey(name: 'ProductRTCID') int? productRtcId,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã nội bộ sản phẩm.
    @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Đơn vị tính.
    @JsonKey(name: 'UnitName') String? unitName,

    /// Địa chỉ kho (ô lưu trữ).
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Vị trí lưu kho.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Số serial.
    @JsonKey(name: 'SerialNumber') String? serialNumber,
    @JsonKey(name: 'Serial') String? serial,
    @JsonKey(name: 'PartNumber') String? partNumber,

    /// Id nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Vị trí kho Modula (vd. `100683: Tray 8 - Vị trí 4`).
    @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,

    /// Id tray Modula chứa sản phẩm (0 = chưa có vị trí Modula).
    @JsonKey(name: 'ModulaLocationID') int? modulaLocationId,

    /// Id vị trí (ô) Modula chi tiết chứa sản phẩm (0 = chưa có).
    @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,

    /// Số lượng tồn trong kho.
    @JsonKey(name: 'NumberInStore') @Default(0) int numberInStore,

    /// Tồn kho thực tế (hệ thống).
    @JsonKey(name: 'InventoryReal') @Default(0) int inventoryReal,

    /// Số lượng nhập.
    @JsonKey(name: 'NumberImport') @Default(0) double numberImport,

    /// Số lượng xuất.
    @JsonKey(name: 'NumberExport') @Default(0) double numberExport,

    /// Số lượng đang mượn.
    @JsonKey(name: 'NumberBorrowing') @Default(0) int numberBorrowing,

    /// Số lượng xuất mượn.
    @JsonKey(name: 'QuantityExportMuon') @Default(0) int quantityExportMuon,

    /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
    @JsonKey(name: 'QuantityActual') double? quantityActual,

    /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
    @JsonKey(name: 'Difference') double? difference,

    /// Ghi chú của dòng kiểm kê.
    @JsonKey(name: 'Note') String? note,

    /// Đã kiểm kê dòng này hay chưa.
    @JsonKey(name: 'HasCounted') @Default(false) bool hasCounted,

    /// Có thuộc vị trí Modula hay không
    @JsonKey(name: 'IsModulaLocation') @Default(false) bool isModulaLocation,

    /// Số lượng đang mượn (chi tiết).
    @JsonKey(name: 'BorrowedQuantity') double? borrowedQuantity,

    /// Số lượng khách hàng đang mượn.
    @JsonKey(name: 'CustomerBorrowedQuantity') double? customerBorrowedQuantity,

    /// Tồn kho tổng.
    @JsonKey(name: 'InventoryQuantity') double? inventoryQuantity,

    /// Id vị trí kho của sản phẩm (0 = chưa có vị trí).
    ///
    /// Dùng để gọi API `get-inventory-sheet-mobile` lọc theo vị trí.
    @JsonKey(name: 'ProductLocationID') int? productLocationId,

    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
  }) = _InventoryCountSheetItem;

  factory InventoryCountSheetItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSheetItemFromJson(json);
}

/// Khoá duy nhất của dòng sản phẩm trong nháp kiểm kê.
///
/// Không dùng `ID` làm khoá vì API trả `ID = 0` cho mọi sản phẩm chưa từng
/// được lưu kiểm kê → nhiều dòng sẽ đè lên nhau và hiển thị chung 1 số.
///
/// Kết hợp id sản phẩm + id vị trí kho + chuỗi vị trí Modula để mỗi dòng
/// trong danh sách có khoá riêng.
extension InventoryCountSheetItemKey on InventoryCountSheetItem {
  String get stagedKey =>
      '$productRtcId|${productLocationId ?? 0}|${modulaLocationName ?? ''}';
}

/// Tách đường dẫn vị trí Modula thành các cấp.
///
/// Cắt tại `-` / `–` có khoảng trắng hai bên (`Tray 1 - Vị trí 3`) để không
/// cắt nhầm tên vốn chứa gạch nối (`T-1`), và tại dấu phẩy (API có lúc trả
/// `Vị trí 7, 102531: tray 24`). Kết quả đã trim và bỏ rỗng.
List<String> splitModulaPath(String path) {
  return path
      .split(RegExp(r'\s*[,;]\s*|\s+[-–]\s+'))
      .map((segment) => segment.trim())
      .where((segment) => segment.isNotEmpty)
      .toList();
}

/// Chuẩn hoá `ModulaLocationName` thành các cấp tên hiển thị.
///
/// API trả tên không đồng nhất: `100683: Tray 8 - Vị trí 4`, `102531: tray 24`,
/// có khi đảo thứ tự cấp (`Vị trí 7, 102531: tray 24`). Hàm này bỏ id tủ và
/// chuẩn hoá hoa/thường của từ khoá (`tray 24` → `Tray 24`, `vi tri 7` →
/// `Vị trí 7`) để tên luôn cùng một dạng.
List<String> normalizeModulaPath(String? raw) {
  final name = (raw ?? '').trim();
  if (name.isEmpty) return const [];
  // Bỏ id tủ ở đầu chuỗi và các id còn sót giữa chuỗi (`100683: `).
  final withoutId = name
      .replaceFirst(RegExp(r'^\s*\d+\s*[:.]\s*'), '')
      .replaceAll(RegExp(r'\b\d{3,}\s*[:.]\s*'), '');
  return splitModulaPath(withoutId)
      .map(_normalizeModulaNameLabel)
      .where((segment) => segment.isNotEmpty)
      .toList();
}

/// Chuẩn hoá 1 cấp tên: `tray 24` → `Tray 24`, `vi tri 7` → `Vị trí 7`.
String _normalizeModulaNameLabel(String segment) {
  final lower = segment.toLowerCase();
  final tray = RegExp(r'^tray\s*(\d+)$').firstMatch(lower);
  if (tray != null) return 'Tray ${tray.group(1)}';
  final detail = RegExp(
    r'^(?:vị trí|vi tri|position|pos)\s*(\d+)$',
  ).firstMatch(lower);
  if (detail != null) return 'Vị trí ${detail.group(1)}';
  return segment;
}

/// Cấp tên là tray (vd. `Tray 24`).
bool _isModulaTrayLabel(String segment) =>
    RegExp(r'^tray\s*\d+$').hasMatch(segment.toLowerCase());

/// Cấp tên là vị trí trong tray (vd. `Vị trí 7`).
bool _isModulaDetailLabel(String segment) =>
    RegExp(r'^(?:vị trí|vi tri|position|pos)\s*\d+$')
        .hasMatch(segment.toLowerCase());

/// Tách vị trí Modula của 1 dòng sản phẩm thành các cấp.
///
/// `ModulaLocationName` không đồng nhất về thứ tự và định dạng nên tray / vị
/// trí được nhận theo nội dung từng cấp thay vì theo vị trí trong chuỗi.
extension InventoryCountSheetItemModula on InventoryCountSheetItem {
  /// Các cấp tên đã chuẩn hoá của vị trí Modula (rỗng khi không có tên).
  List<String> get modulaNameSegments =>
      normalizeModulaPath(modulaLocationName);

  /// Tên tray (cấp tủ), `null` khi API không trả tên tray.
  String? get modulaTrayLabel {
    final segments = modulaNameSegments;
    for (final segment in segments) {
      if (_isModulaTrayLabel(segment)) return segment;
    }
    for (final segment in segments) {
      if (!_isModulaDetailLabel(segment)) return segment;
    }
    return null;
  }

  /// Tên vị trí (cấp ô), `null` khi API không trả tên vị trí.
  String? get modulaDetailLabel {
    final segments = modulaNameSegments;
    for (final segment in segments) {
      if (_isModulaDetailLabel(segment)) return segment;
    }
    return segments.length > 1 ? segments.last : null;
  }
}

/// Số lượng kỳ vọng của hệ thống dùng để tính chênh lệch kiểm kê.
///
/// Công thức chênh lệch theo API:
/// `Difference = QuantityActual - (NumberInStore + NumberBorrowing + QuantityExportMuon)`.
extension InventoryCountSheetItemQuantity on InventoryCountSheetItem {
  double get expectedQuantity =>
      (numberInStore + numberBorrowing + quantityExportMuon).toDouble();
}

/// Vị trí kho / kệ trong đợt kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCount/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ID = 0` — "Chưa có vị trí".
@freezed
class InventoryProductLocation with _$InventoryProductLocation {
  const factory InventoryProductLocation({
    /// Id vị trí kho (0 = chưa có vị trí).
    @JsonKey(name: 'ID') int? id,

    /// Mã vị trí (vd. `K1-T3.1`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Tên vị trí cũ (dùng khi vị trí đã được đổi tên).
    @JsonKey(name: 'OldLocationName') String? oldLocationName,

    /// Id kho chứa vị trí.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Loại vị trí (0 = thường, 1 = kệ...).
    @JsonKey(name: 'LocationType') int? locationType,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Tổng số mã sản phẩm thuộc vị trí này trong đợt kiểm kê.
    @JsonKey(name: 'TotalCount') @Default(0) int totalCount,

    /// Số mã đã kiểm (`QuantityActual` khác null).
    @JsonKey(name: 'CountedCount') @Default(0) int countedCount,

    /// Số mã chưa kiểm.
    @JsonKey(name: 'UncountedCount') @Default(0) int uncountedCount,

    /// Vị trí đã kiểm xong hay chưa.
    @JsonKey(name: 'IsCompleted') @Default(false) bool isCompleted,
  }) = _InventoryProductLocation;

  factory InventoryProductLocation.fromJson(Map<String, dynamic> json) =>
      _$InventoryProductLocationFromJson(json);
}

/// Tủ / tray Modula cha — trả về từ API
/// `GET /WarehouseInventoryCount/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ModulaLocationID = 0` — "Chưa có vị trí".
@freezed
class InventoryModulaLocationGroup with _$InventoryModulaLocationGroup {
  const factory InventoryModulaLocationGroup({
    /// Id tủ Modula (0 = chưa có vị trí).
    @JsonKey(name: 'ModulaLocationID') int? id,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Mã tủ (vd. `TRAY1`).
    @JsonKey(name: 'Code') String? code,

    /// Tên tủ (vd. `Tray 1`).
    @JsonKey(name: 'Name') String? name,

    /// Tổng số mã sản phẩm thuộc tủ này.
    @JsonKey(name: 'TotalCount') @Default(0) int totalCount,

    /// Số mã đã kiểm.
    @JsonKey(name: 'CountedCount') @Default(0) int countedCount,

    /// Số mã chưa kiểm.
    @JsonKey(name: 'UncountedCount') @Default(0) int uncountedCount,

    /// Tủ đã kiểm xong hay chưa.
    @JsonKey(name: 'IsCompleted') @Default(false) bool isCompleted,
  }) = _InventoryModulaLocationGroup;

  factory InventoryModulaLocationGroup.fromJson(Map<String, dynamic> json) =>
      _$InventoryModulaLocationGroupFromJson(json);
}

/// Ô Modula chi tiết — trả về từ API
/// `GET /WarehouseInventoryCount/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ModulaLocationDetailID = 0` — "Chưa có vị trí".
@freezed
class InventoryModulaLocationDetail with _$InventoryModulaLocationDetail {
  const factory InventoryModulaLocationDetail({
    /// Id tủ Modula cha.
    @JsonKey(name: 'ModulaLocationID') int? modulaLocationId,

    /// Thứ tự hiển thị của tủ.
    @JsonKey(name: 'ModulaSTT') int? modulaStt,

    /// Mã tủ Modula.
    @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,

    /// Tên tủ Modula.
    @JsonKey(name: 'Name') String? name,

    /// Id ô Modula chi tiết (0 = chưa có vị trí).
    @JsonKey(name: 'ModulaLocationDetailID') int? detailId,

    /// Thứ tự hiển thị của ô.
    @JsonKey(name: 'DetailSTT') int? detailStt,

    /// Mã ô Modula (vd. `VT1`).
    @JsonKey(name: 'ModulaLocationDetailCode') String? detailCode,

    /// Tên ô Modula (vd. `Vị trí 1`).
    @JsonKey(name: 'ModulaLocationDetailName') String? detailName,

    /// Tên đầy đủ để hiển thị (vd. `Tray 1 - Vị trí 1`).
    @JsonKey(name: 'LocationName') String? locationName,

    /// Tổng số mã sản phẩm thuộc ô này.
    @JsonKey(name: 'TotalCount') @Default(0) int totalCount,

    /// Số mã đã kiểm.
    @JsonKey(name: 'CountedCount') @Default(0) int countedCount,

    /// Số mã chưa kiểm.
    @JsonKey(name: 'UncountedCount') @Default(0) int uncountedCount,

    /// Ô đã kiểm xong hay chưa.
    @JsonKey(name: 'IsCompleted') @Default(false) bool isCompleted,
  }) = _InventoryModulaLocationDetail;

  factory InventoryModulaLocationDetail.fromJson(Map<String, dynamic> json) =>
      _$InventoryModulaLocationDetailFromJson(json);
}

/// Tiến độ kiểm kê theo vị trí — trả về từ API
/// `GET /WarehouseInventoryCount/get-location-progress-mobile`.
///
/// Gồm 3 mảng: vị trí kho, tủ Modula cha và ô Modula chi tiết.
@freezed
class InventoryLocationProgress with _$InventoryLocationProgress {
  const factory InventoryLocationProgress({
    /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ProductLocations')
    @Default([])
    List<InventoryProductLocation> productLocations,

    /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ModulaLocationGroups')
    @Default([])
    List<InventoryModulaLocationGroup> modulaLocationGroups,

    /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ModulaLocations')
    @Default([])
    List<InventoryModulaLocationDetail> modulaLocations,
  }) = _InventoryLocationProgress;

  factory InventoryLocationProgress.fromJson(Map<String, dynamic> json) =>
      _$InventoryLocationProgressFromJson(json);
}
