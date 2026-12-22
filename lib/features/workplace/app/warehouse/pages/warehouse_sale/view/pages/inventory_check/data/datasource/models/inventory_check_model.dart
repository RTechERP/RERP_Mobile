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

    /// Id nhóm sản phẩm của đợt kiểm kê (null = kiểm kê tất cả nhóm).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

    /// Tên nhóm sản phẩm của đợt kiểm kê (vd. `VISION`, `Tất cả`).
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Mã nhóm sản phẩm của đợt kiểm kê (vd. `V`).
    @JsonKey(name: 'ProductGroupCode') String? productGroupCode,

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

    /// Id nhóm sản phẩm cần kiểm kê (null = kiểm kê toàn kho).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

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

    /// Id nhóm sản phẩm của đợt kiểm kê (null = toàn kho).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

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

    /// Id nhóm sản phẩm của đợt (null = kiểm kê tất cả nhóm).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

    /// Tên nhóm sản phẩm của đợt (vd. `VISION`, `Tất cả`).
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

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

/// Nhóm sản phẩm (loại kho) dùng cho đợt kiểm kê.
///
/// Trả về từ API
/// `GET /ProductGroup/product-group-new?warehouseId=1&isDeleted=false&isVisible=true`:
/// `{ "ID": 4, "ProductGroupID": "V", "ProductGroupName": "VISION", ... }`.
@freezed
class InventoryCheckSaleProductGroup with _$InventoryCheckSaleProductGroup {
  const factory InventoryCheckSaleProductGroup({
    /// Id nhóm sản phẩm (khớp `ProductGroupID` trong payload lưu đợt kiểm kê).
    @JsonKey(name: 'ID') int? id,

    /// Mã nhóm sản phẩm (vd. `V`).
    @JsonKey(name: 'ProductGroupID') String? groupCode,

    /// Tên nhóm sản phẩm (vd. `VISION`).
    @JsonKey(name: 'ProductGroupName') String? groupName,

    /// Nhóm đang hiển thị hay bị ẩn.
    @JsonKey(name: 'IsVisible') bool? isVisible,

    /// Id nhân viên phụ trách nhóm.
    @JsonKey(name: 'EmployeeID') int? employeeId,

    /// Id nhóm cha (0 = nhóm gốc).
    @JsonKey(name: 'ParentID') int? parentId,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Cờ xem của nhóm.
    @JsonKey(name: 'IsView') int? isView,
  }) = _InventoryCheckSaleProductGroup;

  factory InventoryCheckSaleProductGroup.fromJson(Map<String, dynamic> json) =>
      _$InventoryCheckSaleProductGroupFromJson(json);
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
///
/// Trả về từ API
/// `GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X`:
/// `{ "ID": 0, "ProductSaleID": 35866, "InventoryQuantity": 0,
/// "QuantityActual": null, "LocationName": "", ... }`.
@freezed
class InventoryCountSaleSheetItem with _$InventoryCountSaleSheetItem {
  const factory InventoryCountSaleSheetItem({
    @JsonKey(name: 'ID') int? id,

    /// Id đợt kiểm kê cha.
    @JsonKey(name: 'WarehouseInventoryCountSaleID')
    int? warehouseInventoryCountSaleId,

    /// Id sản phẩm bán (khớp `ProductSaleID` của API lưu kết quả kiểm kê).
    @JsonKey(name: 'ProductSaleID') int? productSaleId,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã sản phẩm mới (`ProductNewCode`) — mã dùng để hiển thị và quét.
    @JsonKey(name: 'ProductNewCode') String? productNewCode,

    /// Mã QR của sản phẩm.
    @JsonKey(name: 'QCode') String? qCode,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Đơn vị tính.
    @JsonKey(name: 'Unit') String? unitName,

    /// Địa chỉ kho (ô lưu trữ).
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Vị trí lưu kho.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Id nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupID') int? productGroupRtcId,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Số lượng tồn trong kho tại thời điểm lấy phiếu.
    ///
    /// API Sale trả `InventoryQuantity` (tồn thực tế); `TotalQuantityLastActual`
    /// là tồn đã chốt của lần kiểm trước nên không dùng làm số kỳ vọng.
    @JsonKey(name: 'InventoryQuantity') @Default(0) int numberInStore,

    /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
    @JsonKey(name: 'QuantityActual') double? quantityActual,

    /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
    @JsonKey(name: 'Difference') double? difference,

    /// Ghi chú của dòng kiểm kê.
    @JsonKey(name: 'Note') String? note,

    /// Đã kiểm kê dòng này hay chưa.
    @JsonKey(name: 'HasCounted') @Default(false) bool hasCounted,
  }) = _InventoryCountSaleSheetItem;

  factory InventoryCountSaleSheetItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountSaleSheetItemFromJson(json);
}

/// Khoá duy nhất của dòng sản phẩm trong nháp kiểm kê.
///
/// Không dùng `ID` làm khoá vì API trả `ID = 0` cho mọi sản phẩm chưa từng
/// được lưu kiểm kê → nhiều dòng sẽ đè lên nhau và hiển thị chung 1 số.
///
/// Kết hợp id sản phẩm + vị trí kho + địa chỉ ô để mỗi dòng có khoá riêng.
extension InventoryCountSaleSheetItemKey on InventoryCountSaleSheetItem {
  String get stagedKey =>
      '${productSaleId ?? 0}|${locationName ?? ''}|${addressBox ?? ''}';
}

/// Số lượng kỳ vọng của hệ thống dùng để tính chênh lệch kiểm kê.
///
/// Kho Sale chỉ có 1 nguồn tồn (`InventoryQuantity`) nên số kỳ vọng chính là
/// tồn trong kho; chênh lệch = số lượng thực tế kiểm − tồn.
extension InventoryCountSaleSheetItemQuantity on InventoryCountSaleSheetItem {
  double get expectedQuantity => numberInStore.toDouble();
}
