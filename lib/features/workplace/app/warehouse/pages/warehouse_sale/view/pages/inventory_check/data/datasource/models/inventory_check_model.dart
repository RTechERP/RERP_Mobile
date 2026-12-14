import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_check_model.freezed.dart';
part 'inventory_check_model.g.dart';

/// Nhân viên có thể được giao để kiểm kê.
///
/// Trả về từ API `GET /WarehouseInventoryCountSale/get-employees`.
@freezed
class InventoryCheckSaleEmployee with _$InventoryCheckSaleEmployee {
  const factory InventoryCheckSaleEmployee({
    /// Id nhân viên (khớp với `EmployeeID` của đợt kiểm kê).
    @JsonKey(name: 'ID') int? id,

    /// Mã nhân viên (vd. `R0316`).
    @JsonKey(name: 'Code') String? code,

    /// Họ tên nhân viên.
    @JsonKey(name: 'FullName') String? fullName,
  }) = _InventoryCheckSaleEmployee;

  factory InventoryCheckSaleEmployee.fromJson(Map<String, dynamic> json) =>
      _$InventoryCheckSaleEmployeeFromJson(json);
}

/// Một đợt kiểm kê kho.
///
/// Trả về từ API `GET /WarehouseInventoryCountSale/get-all`.
@freezed
class InventoryCountSaleItem with _$InventoryCountSaleItem {
  const factory InventoryCountSaleItem({
    @JsonKey(name: 'ID') int? id,

    /// Mã đợt kiểm kê (vd. `KiemKe_20261018_01`).
    @JsonKey(name: 'Code') String? code,

    /// Tên đợt kiểm kê (vd. `Đợt kiểm kê ngày 18/10/2026`).
    @JsonKey(name: 'Name') String? name,

    /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
    @JsonKey(name: 'WareHouseID') int? warehouseId,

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
  }) = _InventoryCountSaleItem;

  factory InventoryCountSaleItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleItemFromJson(json);
}

/// Payload gửi API `POST /WarehouseInventoryCountSale/save-data` — tạo đợt
/// kiểm kê mới.
///
/// `DateCount` gửi theo chuẩn ISO (`yyyy-MM-ddTHH:mm:ss.SSSZ`).
@freezed
class InventoryCountSaleSavePayload with _$InventoryCountSaleSavePayload {
  const factory InventoryCountSaleSavePayload({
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
  }) = _InventoryCountSaleSavePayload;

  factory InventoryCountSaleSavePayload.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSavePayloadFromJson(json);
}

/// Kết quả trả về từ API `POST /WarehouseInventoryCountSale/save-data`.
///
/// Server bọc trong `{ "message": ..., "data": { ... } }`, phần `data` là
/// thông tin đợt kiểm kê vừa tạo (chưa có `WarehouseName` / `EmployeeName`
/// vì server không trả kèm).
@freezed
class InventoryCountSaleSaveResult with _$InventoryCountSaleSaveResult {
  const factory InventoryCountSaleSaveResult({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'WareHouseID') int? warehouseId,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'DateCount') String? dateCount,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'IsComplete') bool? isComplete,
  }) = _InventoryCountSaleSaveResult;

  factory InventoryCountSaleSaveResult.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSaveResultFromJson(json);
}

/// Chi tiết một đợt kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-by-id?id=X`.
///
/// Dùng để fill sẵn form ở màn chỉnh sửa đợt kiểm kê.
@freezed
class InventoryCountSaleDetail with _$InventoryCountSaleDetail {
  const factory InventoryCountSaleDetail({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,

    /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
    @JsonKey(name: 'WareHouseID') int? warehouseId,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'DateCount') String? dateCount,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'IsComplete') bool? isComplete,
  }) = _InventoryCountSaleDetail;

  factory InventoryCountSaleDetail.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleDetailFromJson(json);
}

/// Phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X`.
///
/// [master] là thông tin đợt kiểm kê, [items] là các dòng sản phẩm kiểm kê.
@freezed
class InventoryCountSaleSheet with _$InventoryCountSaleSheet {
  const factory InventoryCountSaleSheet({
    /// Thông tin đợt kiểm kê.
    @JsonKey(name: 'Master') InventoryCountSaleSheetMaster? master,

    /// Danh sách sản phẩm đã kiểm kê.
    @JsonKey(name: 'Items')
    @Default([])
    List<InventoryCountSaleSheetItem> items,
  }) = _InventoryCountSaleSheet;

  factory InventoryCountSaleSheet.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSheetFromJson(json);
}

/// Thông tin đợt kiểm kê trong phiếu (`Master` của API get-inventory-sheet).
@freezed
class InventoryCountSaleSheetMaster with _$InventoryCountSaleSheetMaster {
  const factory InventoryCountSaleSheetMaster({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,

    /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
    @JsonKey(name: 'WareHouseID') int? warehouseId,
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
  }) = _InventoryCountSaleSheetMaster;

  factory InventoryCountSaleSheetMaster.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSheetMasterFromJson(json);
}

/// Kho dùng cho đợt kiểm kê.
///
/// Trả về từ API `GET /WarehouseInventoryCountSale/get-warehouses`:
/// `{ "ID": 1, "WarehouseCode": "HN", "WarehouseName": "KHO HN", ... }`.
@freezed
class InventoryCheckSaleWarehouse with _$InventoryCheckSaleWarehouse {
  const factory InventoryCheckSaleWarehouse({
    /// Id kho (khớp `WarehouseID` của đợt kiểm kê).
    @JsonKey(name: 'ID') int? id,

    /// Mã kho (vd. `HN`, `HCM`, `BN`).
    @JsonKey(name: 'WarehouseCode') String? warehouseCode,

    /// Tên kho (vd. `KHO HN`).
    @JsonKey(name: 'WarehouseName') String? warehouseName,
  }) = _InventoryCheckSaleWarehouse;

  factory InventoryCheckSaleWarehouse.fromJson(Map<String, dynamic> json) =>
      _$InventoryCheckSaleWarehouseFromJson(json);
}

/// Nhóm sản phẩm RTC trong kho.
///
/// Trả về từ API
/// `GET /ProductRTC/product-group-rtc-new?warehouseId=1&isDeleted=false&isVisible=false&warehouseType=1`.
@freezed
class InventoryProductGroupRtcSale with _$InventoryProductGroupRtcSale {
  const factory InventoryProductGroupRtcSale({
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
  }) = _InventoryProductGroupRtcSale;

  factory InventoryProductGroupRtcSale.fromJson(Map<String, dynamic> json) =>
      _$InventoryProductGroupRtcSaleFromJson(json);
}

/// Một dòng sản phẩm trong phiếu kiểm kê.
@freezed
class InventoryCountSaleSheetItem with _$InventoryCountSaleSheetItem {
  const factory InventoryCountSaleSheetItem({
    @JsonKey(name: 'ID') int? id,

    /// Id đợt kiểm kê cha.
    @JsonKey(name: 'WarehouseInventoryCountID')
    int? warehouseInventoryCountSaleId,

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

    /// Vị trí kho Modula.
    @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,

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
  }) = _InventoryCountSaleSheetItem;

  factory InventoryCountSaleSheetItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSheetItemFromJson(json);
}

/// Khoá duy nhất của dòng sản phẩm trong nháp kiểm kê.
///
/// Không dùng `ID` làm khoá vì API trả `ID = 0` cho mọi sản phẩm chưa từng
/// được lưu kiểm kê → nhiều dòng sẽ đè lên nhau và hiển thị chung 1 số.
///
/// Kết hợp id sản phẩm + id vị trí kho + chuỗi vị trí Modula để mỗi dòng
/// trong danh sách có khoá riêng.
extension InventoryCountSaleSheetItemKey on InventoryCountSaleSheetItem {
  String get stagedKey =>
      '$productRtcId|${productLocationId ?? 0}|${modulaLocationName ?? ''}';
}

/// Số lượng kỳ vọng của hệ thống dùng để tính chênh lệch kiểm kê.
///
/// Công thức chênh lệch theo API:
/// `Difference = QuantityActual - (NumberInStore + NumberBorrowing + QuantityExportMuon)`.
extension InventoryCountSaleSheetItemQuantity on InventoryCountSaleSheetItem {
  double get expectedQuantity =>
      (numberInStore + numberBorrowing + quantityExportMuon).toDouble();
}

/// Vị trí kho / kệ trong đợt kiểm kê — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ID = 0` — "Chưa có vị trí".
@freezed
class InventoryProductLocationSale with _$InventoryProductLocationSale {
  const factory InventoryProductLocationSale({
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
  }) = _InventoryProductLocationSale;

  factory InventoryProductLocationSale.fromJson(Map<String, dynamic> json) =>
      _$InventoryProductLocationSaleFromJson(json);
}

/// Tủ / tray Modula cha — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ModulaLocationID = 0` — "Chưa có vị trí".
@freezed
class InventoryModulaLocationSaleGroup with _$InventoryModulaLocationSaleGroup {
  const factory InventoryModulaLocationSaleGroup({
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
  }) = _InventoryModulaLocationSaleGroup;

  factory InventoryModulaLocationSaleGroup.fromJson(
    Map<String, dynamic> json,
  ) => _$InventoryModulaLocationSaleGroupFromJson(json);
}

/// Ô Modula chi tiết — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-location-progress-mobile`.
///
/// Dòng đầu tiên luôn là `ModulaLocationDetailID = 0` — "Chưa có vị trí".
@freezed
class InventoryModulaLocationSaleDetail
    with _$InventoryModulaLocationSaleDetail {
  const factory InventoryModulaLocationSaleDetail({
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
  }) = _InventoryModulaLocationSaleDetail;

  factory InventoryModulaLocationSaleDetail.fromJson(
    Map<String, dynamic> json,
  ) => _$InventoryModulaLocationSaleDetailFromJson(json);
}

/// Tiến độ kiểm kê theo vị trí — trả về từ API
/// `GET /WarehouseInventoryCountSale/get-location-progress-mobile`.
///
/// Gồm 3 mảng: vị trí kho, tủ Modula cha và ô Modula chi tiết.
@freezed
class InventoryLocationSaleProgress with _$InventoryLocationSaleProgress {
  const factory InventoryLocationSaleProgress({
    /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ProductLocations')
    @Default([])
    List<InventoryProductLocationSale> productLocations,

    /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ModulaLocationGroups')
    @Default([])
    List<InventoryModulaLocationSaleGroup> modulaLocationGroups,

    /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
    @JsonKey(name: 'ModulaLocations')
    @Default([])
    List<InventoryModulaLocationSaleDetail> modulaLocations,
  }) = _InventoryLocationSaleProgress;

  factory InventoryLocationSaleProgress.fromJson(Map<String, dynamic> json) =>
      _$InventoryLocationSaleProgressFromJson(json);
}
