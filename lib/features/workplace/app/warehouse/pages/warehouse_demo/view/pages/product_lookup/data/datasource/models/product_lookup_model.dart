import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_lookup_model.freezed.dart';
part 'product_lookup_model.g.dart';

/// Kệ (cấp cha) hoặc giá để đồ (cấp con) trong kho demo.
///
/// Trả về từ API `GET /ProductLocationtechnical/get-rack-shelves`.
/// Phân cấp xác định theo [parentId]: `null` hoặc `<= 0` là kệ, `> 0` là giá.
@freezed
class ProductLookupRackShelf with _$ProductLookupRackShelf {
  const factory ProductLookupRackShelf({
    /// Id kệ / giá.
    @JsonKey(name: 'ID') int? id,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Loại kho (1 = kho demo, 2 = kho AGV).
    @JsonKey(name: 'WarehouseType') int? warehouseType,

    /// Id kệ cha — `null` hoặc `<= 0` nghĩa là bản ghi này là kệ.
    @JsonKey(name: 'ParentID') int? parentId,

    /// Mã kệ / giá.
    @JsonKey(name: 'Code') String? code,

    /// Tên kệ / giá.
    @JsonKey(name: 'Name') String? name,

    /// Mã kệ cha.
    @JsonKey(name: 'ParentCode') String? parentCode,

    /// Tên kệ cha.
    @JsonKey(name: 'ParentName') String? parentName,

    /// Số giá con của kệ.
    @JsonKey(name: 'ChildCount') int? childCount,

    /// Số vị trí thuộc kệ / giá.
    @JsonKey(name: 'LocationCount') int? locationCount,

    /// Số sản phẩm đang được gán tại kệ / giá.
    @JsonKey(name: 'AssignedProductCount') int? assignedProductCount,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Đã bị xoá hay chưo (server có thể trả `true` hoặc `1`).
    @JsonKey(name: 'IsDeleted') Object? isDeleted,
  }) = _ProductLookupRackShelf;

  factory ProductLookupRackShelf.fromJson(Map<String, dynamic> json) =>
      _$ProductLookupRackShelfFromJson(json);
}

/// Bổ sung thông tin phân cấp cho bản ghi kệ / giá.
extension ProductLookupRackShelfX on ProductLookupRackShelf {
  /// Bản ghi này là kệ (cấp cha) hay giá để đồ (cấp con).
  bool get isRack => (parentId ?? 0) <= 0;

  /// Bản ghi này là giá để đồ (cấp con) hay không.
  bool get isShelf => (parentId ?? 0) > 0;

  /// Bản ghi đã bị xoá hay chưa.
  bool get deleted => isDeleted == true || isDeleted == 1;

  /// Nhãn chính hiển thị trên 1 dòng.
  ///
  /// - Kệ: tên kệ (`Kệ 9`).
  /// - Giá để đồ: mã giá kèm tiền tố (`Giá K9.T4`).
  String get primaryLabel {
    final displayName = (name ?? '').trim();
    final displayCode = (code ?? '').trim();

    if (isRack) {
      if (displayName.isNotEmpty) return displayName;
      return displayCode.isEmpty ? '--' : displayCode;
    }

    if (displayCode.isNotEmpty) return 'Giá $displayCode';
    return displayName.isEmpty ? '--' : displayName;
  }

  /// Nhãn phụ hiển thị dưới [primaryLabel].
  ///
  /// - Kệ: mã kệ (`K9`).
  /// - Giá để đồ: tên giá (`Tầng 3`).
  String get secondaryLabel {
    final displayName = (name ?? '').trim();
    final displayCode = (code ?? '').trim();

    if (isRack) return displayCode.isEmpty ? '' : displayCode;

    if (displayName.isNotEmpty) return displayName;
    final parentDisplayName = (parentName ?? '').trim();
    return parentDisplayName.isEmpty ? '' : parentDisplayName;
  }

  /// Tên hiển thị gộp 1 dòng ngang.
  ///
  /// - Kệ: `Kệ 9 (K9)`.
  /// - Giá để đồ: `Giá K9.T4 (Tầng 3)`.
  ///
  /// Phần trong ngoặc là nhãn phụ, bị bỏ qua nếu rỗng.
  String get displayLabel {
    final secondary = secondaryLabel;
    if (secondary.isEmpty) return primaryLabel;
    return '$primaryLabel ($secondary)';
  }

  /// Chuỗi tìm kiếm gộp mã + tên + tên cha.
  String get searchText =>
      '${(code ?? '').trim()} ${(name ?? '').trim()} ${(parentName ?? '').trim()} '
          '${(parentCode ?? '').trim()}';
}

/// Vị trí / hộp chứa sản phẩm trong kho.
///
/// Trả về từ API `GET /ProductLocationtechnical/get-all`.
@freezed
class ProductLookupLocation with _$ProductLookupLocation {
  const factory ProductLookupLocation({
    /// Id vị trí.
    @JsonKey(name: 'ID') int? id,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Loại kho (1 = kho demo, 2 = kho AGV).
    @JsonKey(name: 'WarehouseType') int? warehouseType,

    /// Id kệ chứa vị trí.
    @JsonKey(name: 'RackID') int? rackId,

    /// Mã kệ chứa vị trí.
    @JsonKey(name: 'RackCode') String? rackCode,

    /// Tên kệ chứa vị trí.
    @JsonKey(name: 'RackName') String? rackName,

    /// Id giá chứa vị trí.
    @JsonKey(name: 'ShelfID') int? shelfId,

    /// Mã giá chứa vị trí.
    @JsonKey(name: 'ShelfCode') String? shelfCode,

    /// Tên giá chứa vị trí.
    @JsonKey(name: 'ShelfName') String? shelfName,

    /// Mã vị trí (vd. `K9.T3.VT3`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí đầy đủ (vd. `Kệ 9 - Tầng 3 - Vị trí 3`).
    @JsonKey(name: 'LocationName') String? locationName,

    /// Tên vị trí cũ (trước khi đổi mã vị trí).
    @JsonKey(name: 'OldLocationName') String? oldLocationName,

    /// Đường dẫn phân cấp (vd. `K9 > K9.T3 > K9.T3.VT3`).
    @JsonKey(name: 'FullPathText') String? fullPathText,

    /// Mã vị trị hiển thị.
    @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,

    /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
    @JsonKey(name: 'RawLocationCode') String? rawLocationCode,

    /// Loại vị trí (số).
    @JsonKey(name: 'LocationType') int? locationType,

    /// Loại vị trị (nhãn).
    @JsonKey(name: 'LocationTypeText') String? locationTypeText,

    /// Tọa độ X trên sơ đồ kho.
    @JsonKey(name: 'CoordinatesX') double? coordinatesX,

    /// Tọa độ Y trên sơ đồ kho.
    @JsonKey(name: 'CoordinatesY') double? coordinatesY,

    /// Ngày tạo bản ghi.
    @JsonKey(name: 'CreatedDate') DateTime? createdDate,

    /// Người tạo bản ghi.
    @JsonKey(name: 'CreatedBy') String? createdBy,

    /// Ngày cập nhật bản ghi.
    @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,

    /// Người cập nhật bản ghi.
    @JsonKey(name: 'UpdatedBy') String? updatedBy,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
    @JsonKey(name: 'IsDeleted') Object? isDeleted,
  }) = _ProductLookupLocation;

  factory ProductLookupLocation.fromJson(Map<String, dynamic> json) =>
      _$ProductLookupLocationFromJson(json);
}

/// Bổ sung thông tin phân cấp cho bản ghi vị trí.
extension ProductLookupLocationX on ProductLookupLocation {
  /// Bản ghi đã bị xoá hay chưa.
  bool get deleted => isDeleted == true || isDeleted == 1;

  /// Vị trí chưa được gán giá để đồ nào hay chưa.
  ///
  /// Đây là nhóm "Vị trí chưa gán giá" mà bản Web hiển thị dưới gốc cây.
  bool get isShelfUnassigned => (shelfId ?? 0) <= 0;

  /// Nhãn chính hiển thị trên 1 dòng.
  ///
  /// Mã vị trí là định danh duy nhất nên được ưu tiên (`K9.T4.VT3`).
  String get primaryLabel {
    final code = (locationCode ?? '').trim();
    if (code.isNotEmpty) return code;

    final display = (locationCodeDisplay ?? '').trim();
    if (display.isNotEmpty) return display;

    final name = (locationName ?? '').trim();
    return name.isEmpty ? '--' : name;
  }

  /// Nhãn phụ hiển thị dưới [primaryLabel] — tên vị trí đầy đủ
  /// (`Kệ 9 - Tầng 3 - Vị trí 3`).
  String get secondaryLabel {
    final name = (locationName ?? '').trim();
    if (name.isNotEmpty) return name;

    final shelf = (shelfName ?? '').trim();
    final rack = (rackName ?? '').trim();
    if (shelf.isNotEmpty && rack.isNotEmpty) return '$rack - $shelf';
    if (shelf.isNotEmpty) return shelf;
    return rack;
  }

  /// Tên hiển thị gộp 1 dòng ngang.
  ///
  /// Mã vị trí kèm tên vị trí trong ngoặc:
  /// `K9.T4.VT3 (Kệ 9 - Tầng 3 - Vị trí 3)`.
  ///
  /// Phần trong ngoặc bị bỏ qua nếu rỗng.
  String get displayLabel {
    final secondary = secondaryLabel;
    final primary = primaryLabel;
    if (secondary.isEmpty || secondary == primary) return primary;
    return '$primary ($secondary)';
  }

  /// Chuỗi tìm kiếm gộp mã + tên + tên kệ / giá.
  String get searchText =>
      '${(locationCode ?? '').trim()} ${(locationCodeDisplay ?? '').trim()} '
      '${(rawLocationCode ?? '').trim()} ${(locationName ?? '').trim()} '
      '${(rackName ?? '').trim()} ${(shelfName ?? '').trim()}';
}

/// Một dòng sản phẩm tra cứu theo vị trí.
///
/// Trả về từ API `GET /ProductLocationtechnical/search-products-by-location`.
@freezed
class ProductLookupItem with _$ProductLookupItem {  const factory ProductLookupItem({
    /// Id bản ghi liên kết sản phẩm ↔ vị trí.
    @JsonKey(name: 'LinkID') int? linkId,

    /// Id sản phẩm RTC.
    @JsonKey(name: 'ID') int? id,

    /// Id mã QR sản phẩm.
    @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,

    /// Mã QR sản phẩm.
    @JsonKey(name: 'ProductQRCode') String? productQrCode,

    /// Trạng thái mã QR (1 = trong kho).
    @JsonKey(name: 'QRStatus') int? qrStatus,

    /// Nhãn trạng thái mã QR (vd. `Trong kho`).
    @JsonKey(name: 'QRStatusText') String? qrStatusText,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã nội bộ sản phẩm.
    @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Số serial.
    @JsonKey(name: 'SerialNumber') String? serialNumber,

    /// Part number.
    @JsonKey(name: 'PartNumber') String? partNumber,

    /// Id kệ.
    @JsonKey(name: 'RackID') int? rackId,

    /// Mã kệ.
    @JsonKey(name: 'RackCode') String? rackCode,

    /// Tên kệ.
    @JsonKey(name: 'RackName') String? rackName,

    /// Id giá.
    @JsonKey(name: 'ShelfID') int? shelfId,

    /// Mã giá.
    @JsonKey(name: 'ShelfCode') String? shelfCode,

    /// Tên giá.
    @JsonKey(name: 'ShelfName') String? shelfName,

    /// Id vị trí.
    @JsonKey(name: 'ProductLocationID') int? productLocationId,

    /// Mã vị trí.
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Địa chỉ lưu kho (ô lưu trữ).
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,
  }) = _ProductLookupItem;

  factory ProductLookupItem.fromJson(Map<String, dynamic> json) =>
      _$ProductLookupItemFromJson(json);
}

/// Bổ sung thông tin vị trí cho dòng sản phẩm.
extension ProductLookupItemX on ProductLookupItem {
  /// Id vị trí đang chứa sản phẩm (null = chưa được gán ô nào).
  int? get locationId {
    final id = productLocationId ?? 0;
    return id > 0 ? id : null;
  }

  /// Id giá để đồ đang chứa sản phẩm (null = chưa được gán giá nào).
  int? get assignedShelfId {
    final id = shelfId ?? 0;
    return id > 0 ? id : null;
  }

  /// Id kệ đang chứa sản phẩm (null = chưa được gán kệ nào).
  int? get assignedRackId {
    final id = rackId ?? 0;
    return id > 0 ? id : null;
  }
}

/// Kiểm tra sản phẩm đã được gán vị trí hợp lệ trong kho hay chưa.
///
/// Sản phẩm được tính là **chưa gán vị trí** khi thỏa một trong hai điều kiện:
/// - không có `ShelfID` (chưa gán giá để đồ), hoặc
/// - `ProductLocationID` trỏ tới một vị trí thuộc nhóm "chưa gán giá"
///   (lấy từ API `get-all`).
///
/// [unassignedLocationIds] là tập id vị trí chưa gán giá của kho.
bool isProductUnassigned(
  ProductLookupItem product,
  Set<int> unassignedLocationIds,
) {
  if (product.assignedShelfId == null) return true;
  final locationId = product.locationId;
  if (locationId == null) return true;
  return unassignedLocationIds.contains(locationId);
}
