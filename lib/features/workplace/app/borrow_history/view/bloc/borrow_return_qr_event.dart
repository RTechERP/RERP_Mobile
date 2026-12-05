part of 'borrow_return_qr_bloc.dart';

@freezed
class BorrowReturnQrEvent with _$BorrowReturnQrEvent {
  /// Tải sản phẩm cần trả + danh sách vị trí kho.
  const factory BorrowReturnQrEvent.load({required List<int> historyIds}) =
      _Load;

  /// Chọn phiếu (sản phẩm) đang thao tác.
  ///
  /// Mỗi phiếu giữ state quét riêng — quét / nhập tay chỉ áp dụng cho phiếu đang
  /// chọn.
  const factory BorrowReturnQrEvent.selectItem(int itemId) = _SelectItem;

  /// Người dùng quét mã QR sản phẩm trả của phiếu đang chọn.
  const factory BorrowReturnQrEvent.scanProductQr({
    required int itemId,
    required String code,
  }) = _ScanProductQr;

  /// Người dùng quét mã QR vị trí trả của phiếu đang chọn.
  const factory BorrowReturnQrEvent.scanLocationQr({
    required int itemId,
    required String code,
  }) = _ScanLocationQr;

  /// Đăng ký trả toàn bộ sản phẩm đã xác nhận.
  const factory BorrowReturnQrEvent.submit() = _Submit;
}
