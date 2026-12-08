import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rtc_erp/common/helpers/location_code_helper.dart';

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

  /// Nhãn tên đầy đủ của node — ưu tiên tên, không dùng mã viết tắt.
  ///
  /// - Kệ: tên kệ (`Kệ 9`).
  /// - Giá để đồ: tên giá (`Tầng 3`).
  String get nameLabel {
    final displayName = (name ?? '').trim();
    if (displayName.isNotEmpty) return displayName;

    final displayCode = (code ?? '').trim();
    return displayCode.isEmpty ? '--' : displayCode;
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

  /// Nhãn hiển thị gộp mã + tên (vd. `HN.DEMO.K1 - Kệ 1`).
  ///
  /// Dùng cho cây vị trí để người dùng thấy được cả mã đầy đủ lẫn tên.
  String get codeNameLabel {
    final displayCode = (code ?? '').trim();
    final displayName = (name ?? '').trim();

    if (displayCode.isEmpty) return displayName.isEmpty ? '--' : displayName;
    if (displayName.isEmpty) return displayCode;
    return '$displayCode - $displayName';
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

    /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
    @JsonKey(name: 'EInkCode') String? eInkCode,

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

  /// Nhãn tên của vị trí — chỉ phần tên cuối cùng, không dùng mã viết tắt.
  ///
  /// `LocationName` trả về đường dẫn đầy đủ (`Kệ 9 - Tầng 3 - Vị trí 3`)
  /// nên chỉ giữ lại phần cuối (`Vị trí 3`).
  ///
  /// Nếu tên không theo định dạng trên thì giữ nguyên văn.
  String get nameLabel {
    final name = (locationName ?? '').trim();
    if (name.isEmpty) {
      final shelf = (shelfName ?? '').trim();
      final rack = (rackName ?? '').trim();
      if (shelf.isNotEmpty && rack.isNotEmpty) return '$rack - $shelf';
      if (shelf.isNotEmpty) return shelf;
      return rack.isEmpty ? '--' : rack;
    }

    final parts = name.split(' - ');
    return parts.last.trim();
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

/// Kiểm tra 1 vị trí có khớp từ khoá tìm kiếm hay không.
///
/// - Tên / tên kệ / tên giá: so khớp chuỗi chứa (không phân biệt hoa thường).
/// - Mã vị trí: so khớp theo [isLocationCodeMatching] (nhận diện được các biến
///   thể cùng một ô, vd. `K2-T6.2` ↔ `K2.T6.2`).
bool isLocationMatching(ProductLookupLocation location, String keyword) {
  final key = keyword.trim();
  if (key.isEmpty) return true;

  final lowerKey = key.toLowerCase();

  final texts = [
    location.locationName,
    location.rackName,
    location.shelfName,
  ];

  final isTextMatch = texts.any((text) {
    final value = (text ?? '').trim().toLowerCase();
    return value.isNotEmpty && value.contains(lowerKey);
  });
  if (isTextMatch) return true;

  return isLocationCodeMatching(location, key);
}

/// Kiểm tra mã của 1 vị trí có khớp chuỗi đã quét hay không.
///
/// Chỉ so trên các mã của vị trí (`LocationCode`, `LocationCodeDisplay`,
/// `RawLocationCode`, `EInkCode`) theo kiểu "chuỗi chứa" — dùng
/// [LocationCodeHelper.searchKey] nên các biến thể cùng một ô vẫn khớp nhau
/// (vd. `K2-T6.2` ↔ `K2.T6.2`) nhưng KHÔNG khớp nhầm mã thiếu cấp
/// (vd. `K2-T6.2` không khớp `T6.2`).
bool isLocationCodeMatching(ProductLookupLocation location, String keyword) {
  final key = LocationCodeHelper.searchKey(keyword);
  if (key.isEmpty) return false;

  return [
    location.locationCode,
    location.locationCodeDisplay,
    location.rawLocationCode,
    location.eInkCode,
  ].any((code) {
    final value = LocationCodeHelper.searchKey(code ?? '');
    return value.isNotEmpty && value.contains(key);
  });
}

/// Tìm các vị trí trong kho có mã khớp chuỗi đã quét.
///
/// Dùng để phát hiện mã quét khớp nhiều vị trí — mỗi vị trí chỉ được tính
/// 1 lần dù khớp qua nhiều mã.
List<ProductLookupLocation> findLocationsByKeyword(
  List<ProductLookupLocation> locations,
  String keyword,
) {
  final key = keyword.trim();
  if (key.isEmpty) return const [];

  final matched = <int, ProductLookupLocation>{};

  for (final location in locations) {
    if (!isLocationCodeMatching(location, key)) continue;

    final id = location.id;
    if (id != null) matched[id] = location;
  }

  return matched.values.toList(growable: false);
}

/// Một dòng sản phẩm tra cứu theo vị trí.
///
/// Trả về từ API `GET /ProductLocationtechnical/search-products-by-location`.
@freezed
class ProductLookupItem with _$ProductLookupItem {
  const factory ProductLookupItem({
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

    /// Mã nhóm sản phẩm (vd. `N9`).
    @JsonKey(name: 'ProductGroupNo') String? productGroupNo,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
    @JsonKey(name: 'FirmName') String? firmName,

    /// Mã serial hệ thống (vd. `313200124`).
    @JsonKey(name: 'Serial') String? serial,

    /// Số serial.
    @JsonKey(name: 'SerialNumber') String? serialNumber,

    /// Đơn vị tính (vd. `PCS`).
    @JsonKey(name: 'UnitCountName') String? unitCountName,

    /// Ghi chú của sản phẩm.
    @JsonKey(name: 'Note') String? note,

    /// Số lượng tổng của bản ghi.
    @JsonKey(name: 'Number') double? number,

    /// Số lượng đang có trong kho.
    @JsonKey(name: 'NumberInStore') double? numberInStore,

    /// Đang được khách mượn hay không.
    @JsonKey(name: 'BorrowCustomer') bool? borrowCustomer,

    /// Ngày tạo bản ghi (ISO).
    @JsonKey(name: 'CreateDate') DateTime? createDate,

    /// Id nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,

    /// Id hãng / đơn vị sản xuất.
    @JsonKey(name: 'FirmID') int? firmId,

    /// Id đơn vị tính.
    @JsonKey(name: 'UnitCountID') int? unitCountId,

    /// Toàn bộ vị trí đang gán cho mã QR này.
    @JsonKey(name: 'AllLocations') String? allLocations,

    /// Tên vị trí cũ (trước khi đổi mã vị trí).
    @JsonKey(name: 'OldLocationName') String? oldLocationName,

    /// Loại vị trí (số).
    @JsonKey(name: 'LocationType') int? locationType,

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

  /// Hãng sản xuất — ưu tiên `Maker`, fallback `FirmName`.
  String get manufacturerName {
    final makerText = (maker ?? '').trim();
    if (makerText.isNotEmpty) return makerText;
    return (firmName ?? '').trim();
  }

  /// Nhãn trạng thái mã QR — fallback theo mã trạng thái khi thiếu nhãn.
  ///
  /// `1` = trong kho, `3` = đã xuất kho.
  String get qrStatusLabel {
    final text = (qrStatusText ?? '').trim();
    if (text.isNotEmpty) return text;
    return switch (qrStatus ?? 0) {
      1 => 'Trong kho',
      2 => 'Đang mượn',
      3 => 'Đã xuất kho',
      _ => '',
    };
  }

  /// Sản phẩm đang trong kho hay không (theo trạng thái mã QR).
  bool get isInStock => qrStatus == 1;

  /// Nội dung ghi chú đã cắt gọn (bỏ khoảng trắng thừa ở đầu / cuối).
  String get noteText => (note ?? '').trim();

  /// Ghi chú đã chuẩn hoá xuống dòng (mỗi dòng ghi chú 1 dòng).
  String get noteLines =>
      noteText.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim();

  /// Số lượng đang có trong kho (0 nếu không có).
  double get inStoreQuantity => numberInStore ?? 0;

  /// Sản phẩm đang được khách mượn hay không.
  bool get isBorrowed => borrowCustomer == true;

  /// Các cấp của đường dẫn vị trí, dùng để hiển thị dạng breadcrumb.
  ///
  /// Mỗi cấp là 1 phần tử riêng, theo thứ tự từ lớn tới nhỏ:
  /// `HN.DEMO.K2` › `Kệ 2` › `Tầng 4` › `Vị trí 5`.
  ///
  /// Vị trí chưa gán kệ (mã legacy như `K2-T6.2`) chỉ có 1 cấp là tên vị trí.
  List<String> get locationPathParts {
    final rackCodeText = (rackCode ?? '').trim();
    final rackNameText = (rackName ?? '').trim();
    final shelfNameText = (shelfName ?? '').trim();
    final locationCodeText = (locationCode ?? '').trim();
    final locationNameText = (locationName ?? '').trim();

    final parts = <String>[
      if (rackCodeText.isNotEmpty) rackCodeText,
      if (rackNameText.isNotEmpty) rackNameText,
      if (shelfNameText.isNotEmpty) shelfNameText,
    ];

    /// Tên vị trí trả về đủ đường dẫn (`Kệ 2 - Tầng 4 - Vị trí 5`) — bỏ các
    /// cấp kệ / tầng ở đầu để chỉ giữ lại tên vị trí (`Vị trí 5`).
    var leaf = locationNameText;
    if (leaf.isNotEmpty) {
      final segments = leaf
          .split(' - ')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      while (segments.isNotEmpty &&
          (segments.first == rackNameText || segments.first == shelfNameText)) {
        segments.removeAt(0);
      }

      /// Tên vị trí trùng với tên kệ / tầng → giữ nguyên tên vị trí.
      leaf = segments.isEmpty ? locationNameText : segments.join(' - ');
    }

    if (leaf.isNotEmpty) {
      parts.add(leaf);
    } else if (locationCodeText.isNotEmpty) {
      parts.add(locationCodeText);
    }

    return parts;
  }

  /// Đường dẫn vị trí đầy đủ: `Kệ 3 › Tầng 6 › New`.
  ///
  /// Ưu tiên [addressBox] (`AddressBox`) vì API trả sẵn địa chỉ đầy đủ
  /// `Kệ 3 - Tầng 6 - New`. Không có thì ghép từ tên kệ / tên giá / tên vị
  /// trí; nếu không có cấp nào thì trả về `--`.
  String get locationPath {
    final address = (addressBox ?? '').trim();
    if (address.isNotEmpty) return address;

    final parts = <String>[
      if ((rackName ?? '').trim().isNotEmpty) (rackName ?? '').trim(),
      if ((shelfName ?? '').trim().isNotEmpty) (shelfName ?? '').trim(),
      if ((locationName ?? '').trim().isNotEmpty) (locationName ?? '').trim(),
    ];

    if (parts.isEmpty) {
      final code = (locationCode ?? '').trim();
      return code.isEmpty ? '--' : code;
    }

    return parts.join(' › ');
  }

  /// Tên kệ hiển thị (fallback sang mã kệ).
  String get rackDisplayName {
    final name = (rackName ?? '').trim();
    if (name.isNotEmpty) return name;
    final code = (rackCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Tên giá để đồ hiển thị (fallback sang mã giá).
  String get shelfDisplayName {
    final name = (shelfName ?? '').trim();
    if (name.isNotEmpty) return name;
    final code = (shelfCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Tên vị trí (hộp) hiển thị (fallback sang mã vị trí).
  String get locationDisplayName {
    final name = (locationName ?? '').trim();
    if (name.isNotEmpty) return name;
    final code = (locationCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Danh sách vị trí của mã QR này — tách theo dấu phẩy.
  ///
  /// `AllLocations` của API có thể chứa nhiều vị trí, phân tách bằng `,`.
  List<String> get allLocationList {
    final text = (allLocations ?? '').trim();
    if (text.isEmpty) return const [];
    return text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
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

/// 1 mã QR sản phẩm kèm vị trí hiện tại.
///
/// Trả về từ API `GET /AddQRCode/get-product-and-qrcode` — dùng cho màn
/// chuyển vị trí sản phẩm.
@freezed
class ProductLocationQr with _$ProductLocationQr {
  const factory ProductLocationQr({
    /// Id bản ghi mã QR.
    @JsonKey(name: 'ID') int? id,

    /// Trạng thái mã QR (1 = trong kho).
    @JsonKey(name: 'Status') int? status,

    /// Id sản phẩm RTC.
    @JsonKey(name: 'ProductRTCID') int? productRtcId,

    /// Mã QR sản phẩm.
    @JsonKey(name: 'ProductQRCode') String? productQrCode,

    /// Mã serial hệ thống.
    @JsonKey(name: 'Serial') String? serial,

    /// Số serial.
    @JsonKey(name: 'SerialNumber') String? serialNumber,

    /// Part number.
    @JsonKey(name: 'PartNumber') String? partNumber,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Id ô vị trí (Modula) chi tiết đang gán.
    @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,

    /// Bản ghi đã bị xoá hay chưa.
    @JsonKey(name: 'IsDeleted') bool? isDeleted,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã nội bộ sản phẩm.
    @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,

    /// Danh sách mã vị trí hiện tại, phân tách bởi dấu phẩy.
    ///
    /// Vd. `K10.T4.VT1, T? CO KHÍ, K9.T3.VT8`.
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Địa chỉ lưu kho (ô lưu trữ) hiện tại.
    ///
    /// Vd. `Kệ 10 - Tầng 4 - Vị trí 1, TỦ CƠ KHÍ, Kệ 9 - Tầng 3 - Vị trí 8`.
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Ghi chú của sản phẩm.
    @JsonKey(name: 'Note') String? note,

    /// Nhãn trạng thái mã QR (vd. `Trong kho`).
    @JsonKey(name: 'StatusText') String? statusText,

    /// Tên vị trí Modula hiện tại.
    @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,

    /// Vị trí hiện tại đã map từ sản phẩm ở màn tra cứu.
    ///
    /// Không từ API — được ghi đè khi bloc ghép với danh sách sản phẩm màn
    /// trước để có đường dẫn đầy đủ (kệ › giá › mã vị trí).
    String? currentLocation,
  }) = _ProductLocationQr;

  factory ProductLocationQr.fromJson(Map<String, dynamic> json) =>
      _$ProductLocationQrFromJson(json);
}

/// Payload gán mã QR sản phẩm sang vị trí mới.
///
/// Gửi lên API `POST /ProductLocationtechnical/assign-qrcode-locations`.
@freezed
class AssignQrcodeLocationsRequest with _$AssignQrcodeLocationsRequest {
  const factory AssignQrcodeLocationsRequest({
    /// Id kho (kho demo dùng `1`).
    @JsonKey(name: 'warehouseID') required int warehouseID,

    /// Danh sách id mã QR sản phẩm cần chuyển.
    @JsonKey(name: 'productRTCQRCodeIDs') required List<int> productRTCQRCodeIDs,

    /// Danh sách id vị trí đích.
    @JsonKey(name: 'locationIDs') required List<int> locationIDs,

    /// Thay thế các vị trí hiện tại của mã QR hay không.
    @JsonKey(name: 'replaceExisting') required bool replaceExisting,
  }) = _AssignQrcodeLocationsRequest;

  factory AssignQrcodeLocationsRequest.fromJson(Map<String, dynamic> json) =>
      _$AssignQrcodeLocationsRequestFromJson(json);
}

/// Tạo mã QR từ dòng sản phẩm ở màn tra cứu.
///
/// Dùng làm fallback khi API `get-product-and-qrcode` không trả về bản ghi
/// tương ứng — để màn chuyển vị trí vẫn hiển thị đủ mã QR của phạm vi vị
/// trí đang chọn.
ProductLocationQr locationQrFromLookupItem(ProductLookupItem item) {
  return ProductLocationQr(
    id: item.productRtcQrCodeId,
    status: item.qrStatus,
    productQrCode: item.productQrCode,
    productCode: item.productCode,
    productName: item.productName,
    addressBox: item.addressBox,
    locationCode: item.locationCode,
    statusText: item.qrStatusText,
    currentLocation: item.locationPath,
  );
}

/// Bổ sung thông tin hiển thị cho mã QR.
extension ProductLocationQrX on ProductLocationQr {
  /// Mã QR sản phẩm (fallback sang mã sản phẩm khi thiếu).
  String get qrLabel {
    final qr = (productQrCode ?? '').trim();
    if (qr.isNotEmpty) return qr;
    final code = (productCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Tên sản phẩm (fallback sang mã sản phẩm).
  String get productNameLabel {
    final name = (productName ?? '').trim();
    if (name.isNotEmpty) return name;
    final code = (productCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Vị trí hiện tại — ưu tiên [currentLocation] đã map, không thì [addressBox],
  /// không thì [locationCode], không thì [modulaLocationName].
  String get currentLocationLabel {
    final mapped = (currentLocation ?? '').trim();
    if (mapped.isNotEmpty) return mapped;

    final address = (addressBox ?? '').trim();
    if (address.isNotEmpty) return address;

    final codes = (locationCode ?? '').trim();
    if (codes.isNotEmpty) return codes;

    final name = (modulaLocationName ?? '').trim();
    return name.isEmpty ? 'Chưa gán vị trí' : name;
  }

  /// Nhãn trạng thái (fallback theo mã trạng thái khi thiếu nhãn).
  String get statusLabel {
    final text = (statusText ?? '').trim();
    if (text.isNotEmpty) return text;
    return switch (status ?? 0) {
      1 => 'Trong kho',
      2 => 'Đang mượn',
      3 => 'Đã xuất kho',
      _ => '',
    };
  }
}
