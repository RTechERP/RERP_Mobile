import 'package:freezed_annotation/freezed_annotation.dart';

part 'borrow_history_model.freezed.dart';
part 'borrow_history_model.g.dart';

/// Một dòng lịch sử mượn sản phẩm của người dùng đang đăng nhập.
///
/// Trả về từ API `GET /borrow/get-product-history` với `userID` = id người
/// dùng hiện tại và `status` = `1,4` (đang mượn + đăng ký trả).
@freezed
class BorrowHistoryItem with _$BorrowHistoryItem {
  const factory BorrowHistoryItem({
    /// Id phiếu mượn.
    @JsonKey(name: 'ID') int? id,

    /// Trạng thái phiếu (1 = đang mượn, 4 = đăng ký trả).
    @JsonKey(name: 'Status') int? status,

    /// Trạng thái mới của phiếu (dùng để hiển thị chip).
    @JsonKey(name: 'StatusNew') int? statusNew,

    /// Nhãn trạng thái do server trả về (vd. `Đăng ký trả`).
    @JsonKey(name: 'StatusText') String? statusText,

    /// Id sản phẩm RTC.
    @JsonKey(name: 'ProductRTCID') int? productRtcId,

    /// Id QR code sản phẩm.
    @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,

    /// Thời điểm mượn (ISO).
    @JsonKey(name: 'DateBorrow') String? dateBorrow,

    /// Hạn trả dự kiến (ISO).
    @JsonKey(name: 'DateReturnExpected') String? dateReturnExpected,

    /// Thời điểm trả thực tế (ISO, null = chưa trả).
    @JsonKey(name: 'DateReturn') String? dateReturn,

    /// Id người mượn.
    @JsonKey(name: 'PeopleID') int? peopleId,

    /// Họ tên người mượn (vd. `R0198 - Nguyễn Thanh Chiến`).
    @JsonKey(name: 'FullName') String? fullName,

    /// Người mượn trước đó.
    @JsonKey(name: 'OldBorrower') String? oldBorrower,

    /// Dự án sử dụng.
    @JsonKey(name: 'Project') String? project,

    /// Ghi chú.
    @JsonKey(name: 'Note') String? note,

    /// Số lượng đã mượn.
    @JsonKey(name: 'NumberBorrow') double? numberBorrow,

    /// Người quản lý đã xác nhận hay chưa.
    @JsonKey(name: 'AdminConfirm') @Default(false) bool adminConfirm,

    /// Mã phiếu xuất kho liên quan.
    @JsonKey(name: 'BillExportCode') String? billExportCode,

    /// Nhãn loại phiếu xuất kho.
    @JsonKey(name: 'BillTypeText') String? billTypeText,

    /// Id nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Mã nội bộ sản phẩm.
    @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Tên đơn vị tính (vd. `PCS`).
    @JsonKey(name: 'UnitCountName') String? unitCountName,

    /// Số lượng còn lại.
    @JsonKey(name: 'Number') double? number,

    /// Trạng thái sản phẩm.
    @JsonKey(name: 'StatusProduct') @Default(false) bool statusProduct,

    /// Số serial.
    @JsonKey(name: 'Serial') String? serial,

    /// Số serial.
    @JsonKey(name: 'SerialNumber') String? serialNumber,

    /// Part number.
    @JsonKey(name: 'PartNumber') String? partNumber,

    /// Địa chỉ lưu kho (ô lưu trữ) — hiển thị là "vị trí hộp".
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// QR code sản phẩm.
    @JsonKey(name: 'ProductQRCode') String? productQrCode,

    /// Tên phòng ban của người mượn.
    @JsonKey(name: 'DepartmentName') String? departmentName,

    /// Vị trí kho Modula (tủ / kệ).
    @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,

    /// Mã vị trí kho Modula.
    @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,

    /// Id ô Modula chi tiết.
    @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,

    /// Mã ô Modula chi tiết.
    @JsonKey(name: 'ModulaLocationDetailCode') String? modulaLocationDetailCode,

    /// Tên ô Modula chi tiết.
    @JsonKey(name: 'ModulaLocationDetailName') String? modulaLocationDetailName,

    /// Tên kho.
    @JsonKey(name: 'WarehouseName') String? warehouseName,

    /// Vị trí trả sản phẩm (sau khi trả).
    @JsonKey(name: 'ReturnLocationName') String? returnLocationName,

    /// Sản phẩm đã có QR hay chưa.
    @JsonKey(name: 'HasQRCode') @Default(false) bool hasQrCode,

    /// Trạng thái xác nhận vị trí (dùng để sinh nhãn khi server không trả text).
    @JsonKey(name: 'LocationConfirmStatus') int? locationConfirmStatus,

    /// Nhãn xác nhận vị trí do server trả về (vd. `Chưa có QR`).
    @JsonKey(name: 'LocationConfirmText') String? locationConfirmText,

    /// Trạng thái người mượn.
    @JsonKey(name: 'StatusPerson') int? statusPerson,

    /// Nhãn trạng thái người mượn.
    @JsonKey(name: 'StatusPersonText') String? statusPersonText,

    /// Bản ghi đã bị xoá hay chưa.
    @JsonKey(name: 'IsDelete') @Default(false) bool isDelete,
  }) = _BorrowHistoryItem;

  factory BorrowHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$BorrowHistoryItemFromJson(json);
}

/// Các giá trị hiển thị đã được chuẩn hoá từ dữ liệu thô của API.
extension BorrowHistoryItemDisplay on BorrowHistoryItem {
  /// Vị trí hộp (ô lưu trữ) — lấy từ `AddressBox`, rút gọn.
  ///
  /// - Server có thể trả dạng `-Kho KT` (dấu `-` chỉ là ký hiệu kho) → bỏ dấu
  ///   `-` ở đầu.
  /// - Server có thể trả dạng `K5-T2.3 (New)-K5-T2.3 (New) TOOL (Thước...)` →
  ///   chỉ giữ mã vị trí đầu tiên kèm hậu tố `(New)` nếu có.
  String get boxLocation {
    var raw = (addressBox ?? '').trim();
    while (raw.startsWith('-')) {
      raw = raw.substring(1).trim();
    }
    if (raw.isEmpty) return '';

    /// Lấy mã vị trí ở đầu: "K5-T2.3" hoặc "K5-T2.3 (New)".
    final match = RegExp(
      r'^[A-Za-z0-9]+-[A-Za-z0-9.]+(?:\s*\((?:New)\))?',
      caseSensitive: false,
    ).firstMatch(raw);
    if (match != null) return match.group(0)!;

    /// Dự phòng: cắt tại dấu phân cách " - " nếu có.
    return raw.split(' - ').first.trim();
  }

  /// Vị trí Modula, rút gọn.
  ///
  /// Ưu tiên tên tủ / kệ (`ModulaLocationName`), không có thì lấy tên ô chi
  /// tiết, cuối cùng lấy mã vị trí. Giá trị `-` của server được coi là rỗng.
  /// Chuỗi `Vị trí` được rút gọn thành `VT` (ví dụ `Tray 18 - Vị trí 6` →
  /// `Tray 18 - VT 6`).
  String get modulaLocation {
    final name = (modulaLocationName ?? '').trim();
    if (name.isNotEmpty && name != '-') return _shortenModula(name);

    final detailName = (modulaLocationDetailName ?? '').trim();
    if (detailName.isNotEmpty && detailName != '-') return _shortenModula(detailName);

    return (modulaLocationCode ?? '').trim();
  }

  /// Rút gọn nhãn vị trí Modula: `Vị trí` → `VT`, giới hạn độ dài.
  static String _shortenModula(String raw) {
    final text = raw.replaceAll(RegExp(r'Vị\s+trí', caseSensitive: false), 'VT');
    if (text.length <= 24) return text;
    return '${text.substring(0, 24)}...';
  }

  /// Vị trí trả sản phẩm (rỗng nếu chưa trả).
  String get returnLocation => _shorten((returnLocationName ?? '').trim());

  /// Rút gọn chuỗi vị trí: cắt tại dấu phân cách " - " và giới hạn độ dài.
  static String _shorten(String raw) {
    if (raw.isEmpty) return '';
    final first = raw.split(' - ').first.trim();
    if (first.length <= 24) return first;
    return '${first.substring(0, 24)}...';
  }

  /// Đã trả thực tế hay chưa.
  bool get hasReturned => (dateReturn ?? '').trim().isNotEmpty;

  /// Nhãn trạng thái phiếu (fallback khi server không trả `StatusText`).
  String get statusLabel {
    final text = (statusText ?? '').trim();
    if (text.isNotEmpty) return text;

    switch (statusNew ?? status) {
      case 1:
        return 'Đang mượn';
      case 4:
        return 'Đăng ký trả';
      default:
        return 'Không rõ';
    }
  }

  /// Nhãn chip xác nhận vị trí.
  ///
  /// Chỉ hiển thị khi phiếu ở trạng thái `Đăng ký trả` (`StatusNew` = 4).
  /// Nhãn lấy theo `LocationConfirmText` của server:
  /// - `Chờ xác nhận vị trí` → `Vị trí` (màu vàng).
  /// - `Đã xác nhận vị trí` → `Vị trí` (màu xanh).
  /// - `Chưa có QR` → giữ nguyên nhãn này (màu xám).
  String? get qrConfirmLabel {
    if ((statusNew ?? status) != 4) return null;

    final text = (locationConfirmText ?? '').trim();
    if (text == 'Chưa có QR') return text;

    switch (locationConfirmStatus) {
      case 1:
      case 2:
        return 'Vị trí';
      default:
        return text.isEmpty ? null : text;
    }
  }

  /// Vị trí đã được xác nhận hay chưa — dựa trên `LocationConfirmStatus` và
  /// `LocationConfirmText` của server.
  bool get isLocationConfirmed {
    switch (locationConfirmStatus) {
      case 2:
        return true;
      case 1:
        return false;
    }

    final text = (locationConfirmText ?? '').trim();
    if (text == 'Đã xác nhận vị trí') return true;
    if (text == 'Chờ xác nhận vị trí') return false;

    return false;
  }

  /// Nhãn trạng thái duyệt của phiếu.
  ///
  /// Trả về `null` khi phiếu chưa được duyệt (`AdminConfirm` = false) — lúc đó
  /// không hiển thị chip duyệt.
  String? get approveLabel => adminConfirm ? 'Đã duyệt' : null;

  /// Sản phẩm đã có mã QR để hiển thị hay chưa — theo `ProductQRCode`.
  ///
  /// Dùng làm điều kiện chọn cách đăng ký trả: có QR → chỉ `Trả - QR`,
  /// không có QR → chỉ `Trả - Không QR`.
  bool get hasProductQrCode => (productQrCode ?? '').trim().isNotEmpty;

  /// Phiếu đã ở trạng thái `Đăng ký trả` (`StatusNew` = 4) hay chưa.
  ///
  /// Phiếu đã đăng ký trả thì không được chọn thêm để đăng ký trả lần nữa.
  bool get isReturnRegistered => (statusNew ?? status) == 4;
}
