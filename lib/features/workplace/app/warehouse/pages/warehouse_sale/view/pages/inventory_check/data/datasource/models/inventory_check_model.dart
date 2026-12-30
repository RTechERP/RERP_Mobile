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

    /// Id vị trí của dòng phiếu (mỗi dòng thuộc đúng 1 vị trí).
    @JsonKey(name: 'LocationID') int? locationId,

    /// Mã vị trí của dòng phiếu (vd. `HN.6.D2.T4.G4.1`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Đường dẫn đầy đủ của vị trí (vd. `KHO DỰ ÁN > ... > G4.1`).
    @JsonKey(name: 'FullPathText') String? fullPathText,

    /// Đã có sổ cái tồn theo vị trí hay chưa (`HasLocationLedger`).
    ///
    /// Khi `true`, `InventoryQuantity` của dòng bằng `LocationQty`; khi
    /// `false`, `InventoryQuantity` bằng tồn thực tế của cả sản phẩm.
    @JsonKey(name: 'HasLocationLedger') bool? hasLocationLedger,

    /// Đã xác nhận hoàn thành kiểm kê tại vị trí của dòng này hay chưa.
    ///
    /// Hoàn thành / mở lại quản lý độc lập theo từng cặp
    /// `(ProductSaleID, LocationID)` — hoàn thành vị trí này không ảnh
    /// hưởng trạng thái của sản phẩm ở vị trí khác.
    @JsonKey(name: 'IsComplete') @Default(false) bool isComplete,

    /// Serial của sản phẩm tại dòng này.
    @JsonKey(name: 'Serial') String? serial,

    /// Tồn thực tế của sản phẩm (`InventoryQuantity`).
    ///
    /// Có thể nhận số nguyên hoặc số thập phân (`.xx`) từ API nên lưu `double`
    /// để không mất phần lẻ khi parse — đây là tổng tồn dùng để tính chênh lệch
    /// kiểm kê và là tổng phải khớp khi phân bổ số lượng theo nhiều vị trí.
    @JsonKey(name: 'InventoryQuantity') @Default(0) double numberInStore,

    /// Tổng tồn đã chốt của lần kiểm trước (`TotalQuantityLastActual`).
    ///
    /// Chỉ để tham chiếu, không dùng làm số kỳ vọng hay tổng phân bổ.
    @JsonKey(name: 'TotalQuantityLastActual') double? totalQuantityLastActual,

    /// Tồn tại vị trí của dòng này theo sổ vị trí (`LocationQty`).
    ///
    /// Chỉ là số tồn nằm ở ô của dòng phiếu, không phải tổng tồn của sản
    /// phẩm — xem `locationStockQuantity`.
    @JsonKey(name: 'LocationQty') double? locationQty,

    /// Số vị trí sản phẩm đang có (`LocationCount`).
    @JsonKey(name: 'LocationCount') int? locationCount,

    /// Tổng số lượng thực tế đã kiểm của sản phẩm (`TotalActualByProduct`).
    @JsonKey(name: 'TotalActualByProduct') double? totalActualByProduct,

    /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
    @JsonKey(name: 'QuantityActual') double? quantityActual,

    /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
    @JsonKey(name: 'Difference') double? difference,

    /// Ghi chú của dòng kiểm kê.
    @JsonKey(name: 'Note') String? note,

    /// Đã kiểm kê dòng này hay chưa.
    @JsonKey(name: 'HasCounted') @Default(false) bool hasCounted,

    /// Mã dự án còn nhập chưa xuất của sản phẩm tại kho của đợt kiểm kê
    /// (MD mục 3.1.1).
    ///
    /// Nhiều mã nối bằng `", "`. Phạm vi theo sản phẩm + kho, không theo
    /// vị trí — các dòng cùng `ProductSaleID` có cùng giá trị. Chỉ để hiển
    /// thị / tìm kiếm cục bộ trên mobile, không gửi lại trong
    /// `save-count-details`. Có thể `null`/rỗng/không có khi backend chưa
    /// triển khai.
    @JsonKey(name: 'ProjectCodeUnexported') String? projectCodeUnexported,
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
  /// Khoá theo cặp (`ProductSaleID`, `LocationID`) — mỗi dòng phiếu là một
  /// cặp riêng nên cùng một sản phẩm ở hai vị trí là hai dòng khác nhau.
  /// Dòng chưa có `LocationID` (chưa gán vị trí mới) dùng `AddressBox` làm
  /// phần phân biệt dự phòng để không đè nháp của các dòng khác.
  String get stagedKey =>
      '${productSaleId ?? 0}|${locationId ?? 0}|${locationId == null || locationId == 0 ? (addressBox ?? '') : ''}';
}

/// Phân biệt hai nguồn tồn của một dòng phiếu:
///
/// - [numberInStore] (`InventoryQuantity`): tồn thực tế — số kỳ vọng để
///   tính chênh lệch và tổng phải khớp khi phân bổ theo nhiều vị trí.
/// - [locationQty] (`LocationQty`): tồn vị trí — số tồn tại riêng ô của
///   dòng này theo sổ vị trí, chỉ để hiển thị.
extension InventoryCountSaleSheetItemQuantity on InventoryCountSaleSheetItem {
  /// Tổng tồn hiển thị trên UI (`TotalQuantityLastActual`).
  ///
  /// Đây là số dùng riêng cho ô nhãn "Tổng tồn" (card, chi tiết, sheet sửa
  /// và dòng tổng của phiếu) — không dùng để tính chênh lệch hay chốt
  /// tổng phân bổ (hai việc đó vẫn theo [totalStockQuantity]).
  double? get displayTotalStockQuantity => totalQuantityLastActual;

  /// Tồn thực tế của sản phẩm (`InventoryQuantity`).
  ///
  /// Chỉ dùng làm số kỳ vọng (tính chênh lệch) và tổng phải khớp khi phân
  /// bổ theo nhiều vị trí — không hiển thị ở ô "Tổng tồn".
  double get totalStockQuantity => numberInStore;

  /// Tồn vị trí của dòng này (`LocationQty`).
  ///
  /// Null khi phản hồi không có trường này để UI hiển thị `--`.
  double? get locationStockQuantity => locationQty;

  /// Danh sách mã dự án chưa xuất đã tách từng mã.
  ///
  /// `ProjectCodeUnexported` nối nhiều mã bằng `", "` (MD mục 3.1.1) — tách
  /// theo dấu phẩy, bỏ mã rỗng và giữ nguyên thứ tự server trả về (giảm dần
  /// theo SL chưa xuất). Trả về danh sách rỗng khi backend chưa triển khai
  /// trường này.
  List<String> get projectCodesUnexported => [
    for (final part in (projectCodeUnexported ?? '').split(','))
      if (part.trim().isNotEmpty) part.trim(),
  ];

  /// Sản phẩm còn tồn thực tế hay không.
  bool get hasTotalStock => totalStockQuantity > 0;

  /// Số lượng kỳ vọng: tồn thực tế của sản phẩm.
  ///
  /// Chênh lệch = số lượng thực tế kiểm − tồn thực tế.
  double get expectedQuantity => totalStockQuantity;
}
