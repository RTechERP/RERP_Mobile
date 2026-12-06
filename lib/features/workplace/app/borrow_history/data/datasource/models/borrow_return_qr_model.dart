import 'package:freezed_annotation/freezed_annotation.dart';

part 'borrow_return_qr_model.freezed.dart';
part 'borrow_return_qr_model.g.dart';

/// Một vị trí trong kho — trả về từ
/// `GET /ProductLocationtechnical/get-all?warehouseID=1`.
///
/// Dùng để đối chiếu mã vị trí khi người dùng quét QR vị trí trả.
@freezed
class BorrowReturnLocation with _$BorrowReturnLocation {
  const factory BorrowReturnLocation({
    /// Id vị trí.
    @JsonKey(name: 'ID') int? id,

    /// Mã vị trí (vd. `K10.T4.VT5`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Mã vị trí hiển thị.
    @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,

    /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
    @JsonKey(name: 'RawLocationCode') String? rawLocationCode,

    /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
    @JsonKey(name: 'EInkCode') String? eInkCode,

    /// Tên vị trí.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Tên kệ.
    @JsonKey(name: 'RackName') String? rackName,

    /// Tên giá.
    @JsonKey(name: 'ShelfName') String? shelfName,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,
  }) = _BorrowReturnLocation;

  factory BorrowReturnLocation.fromJson(Map<String, dynamic> json) =>
      _$BorrowReturnLocationFromJson(json);
}

/// Kết quả đối chiếu mã vị trí quét với vị trí quy định — trả về từ
/// `GET /HistoryProductRTC/verify-return-location`.
///
/// Server là nguồn chuẩn xác định vị trí quét có đúng vị trí quy định hay không,
/// kèm thông báo tiếng Việt sẵn để hiển thị cho người dùng.
@freezed
class BorrowReturnLocationVerify with _$BorrowReturnLocationVerify {
  const factory BorrowReturnLocationVerify({
    /// Vị trí quét có đúng vị trí quy định hay không.
    @JsonKey(name: 'IsValid') bool? isValid,

    /// Có cần tự gán vị trí quét cho sản phẩm hay không.
    @JsonKey(name: 'ShouldAutoAssignLocation') bool? shouldAutoAssignLocation,

    /// Thông báo kết quả (tiếng Việt, sẵn để hiển thị).
    @JsonKey(name: 'Message') String? message,

    /// Id vị trí đã quét.
    @JsonKey(name: 'ScannedLocationID') int? scannedLocationId,

    /// Mã vị trí đã quét.
    @JsonKey(name: 'ScannedLocationCode') String? scannedLocationCode,

    /// Tên vị trí đã quét.
    @JsonKey(name: 'ScannedLocationName') String? scannedLocationName,

    /// Danh sách id vị trí quy định.
    @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,

    /// Danh sách mã vị trí quy định.
    @JsonKey(name: 'ExpectedLocationCodes') List<String>? expectedLocationCodes,

    /// Tên đầy đủ vị trí quy định.
    @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames,
  }) = _BorrowReturnLocationVerify;

  factory BorrowReturnLocationVerify.fromJson(Map<String, dynamic> json) =>
      _$BorrowReturnLocationVerifyFromJson(json);
}

/// Payload đăng ký trả sản phẩm có QR — gửi lên
/// `POST /HistoryProductRTC/save-data-product-qr`.
///
/// Mỗi sản phẩm đã quét đủ mã QR sản phẩm + mã QR vị trí tạo ra 1 bản ghi.
@freezed
class BorrowReturnQrPayload with _$BorrowReturnQrPayload {
  const factory BorrowReturnQrPayload({
    /// Id bản ghi lịch sử trả sản phẩm.
    @JsonKey(name: 'ID') int? id,

    /// Id mã QR sản phẩm.
    @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,

    /// Id sản phẩm RTC.
    @JsonKey(name: 'ProductRTCID') int? productRtcId,

    /// Id vị trí đã quét (ô Modula trong kho).
    @JsonKey(name: 'ProductLocationID') int? productLocationId,

    /// Trạng thái đăng ký trả (4 = đăng ký trả).
    @JsonKey(name: 'Status') int? status,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,
  }) = _BorrowReturnQrPayload;

  factory BorrowReturnQrPayload.fromJson(Map<String, dynamic> json) =>
      _$BorrowReturnQrPayloadFromJson(json);
}

/// Một sản phẩm cần quét QR để đăng ký trả — trả về từ
/// `POST /HistoryProductRTC/get-return-items-by-history-ids`.
///
/// Mỗi sản phẩm có 1 mã QR sản phẩm (`ProductQRCode`) và danh sách vị trí quy
/// định (`ExpectedLocationCodes`) — nơi sản phẩm được phép trả.
@freezed
class BorrowReturnItem with _$BorrowReturnItem {
  const factory BorrowReturnItem({
    /// Id bản ghi lịch sử trả sản phẩm.
    @JsonKey(name: 'ID') int? id,

    /// Id phiếu mượn gốc.
    @JsonKey(name: 'HistoryProductRTCID') int? historyProductRtcId,

    /// Id mã QR sản phẩm.
    @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,

    /// Id sản phẩm RTC.
    @JsonKey(name: 'ProductRTCID') int? productRtcId,

    /// Mã QR sản phẩm — dùng để quét / nhập tay đối chiếu.
    @JsonKey(name: 'ProductQRCode') String? productQrCode,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã nội bộ sản phẩm.
    @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,

    /// Địa chỉ lưu kho của sản phẩm.
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Ghi chú.
    @JsonKey(name: 'Note') String? note,

    /// Số lượng mượn.
    @JsonKey(name: 'NumberBorrow') double? numberBorrow,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Danh sách id vị trí quy định được phép trả.
    @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,

    /// Danh sách mã vị trí quy định được phép trả.
    @JsonKey(name: 'ExpectedLocationCodes') List<String>? expectedLocationCodes,

    /// Tên đầy đủ của các vị trí quy định.
    @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames,
  }) = _BorrowReturnItem;

  factory BorrowReturnItem.fromJson(Map<String, dynamic> json) =>
      _$BorrowReturnItemFromJson(json);
}

/// Các giá trị hiển thị đã chuẩn hoá từ dữ liệu thô của API.
extension BorrowReturnItemDisplay on BorrowReturnItem {
  /// Mã QR sản phẩm đã chuẩn hoá (bỏ khoảng trắng thừa).
  String get qrCode => (productQrCode ?? '').trim();

  /// Các mã có thể dán trên tem QR của sản phẩm.
  ///
  /// Tem vật lý có thể in mã QR nội bộ (`ProductQRCode`), mã sản phẩm
  /// (`ProductCode`) hoặc mã nội bộ (`ProductCodeRTC`) — mỗi sản phẩm chỉ có 1
  /// trong 3 giá trị này là khác nhau.
  List<String> get productCodeCandidates => [
    (productQrCode ?? '').trim(),
    (productCode ?? '').trim(),
    (productCodeRtc ?? '').trim(),
  ].where((code) => code.isNotEmpty && code != '.').toList();

  /// Mã đã quét có khớp 1 trong các mã của sản phẩm này hay không.
  bool matchesAnyProductCode(String code) {
    final value = code.trim().toLowerCase();
    if (value.isEmpty) return false;

    return productCodeCandidates.any(
      (candidate) =>
          candidate.isNotEmpty && candidate.toLowerCase() == value,
    );
  }

  /// Khoá định danh 1 phiếu trong màn quét.
  ///
  /// `ID` của API có thể = 0 (bản ghi chưa được gán) nên dùng
  /// `HistoryProductRTCID` — luôn khác nhau theo từng phiếu mượn.
  int get key => historyProductRtcId ?? 0;

  /// Danh sách mã vị trí quy định (đã chuẩn hoá, bỏ rỗng).
  List<String> get expectedCodes => (expectedLocationCodes ?? const [])
      .map((code) => code.trim())
      .where((code) => code.isNotEmpty)
      .toList();

  /// Vị trí quy định hiển thị — gộp nhiều mã vị trí bằng dấu `, `.
  String get expectedLocationText {
    final codes = expectedCodes;
    if (codes.isNotEmpty) return codes.join(', ');

    final names = (expectedLocationNames ?? '').trim();
    return names.isEmpty ? '--' : names;
  }
}
