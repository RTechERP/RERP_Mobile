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

  /// Người dùng quét / nhập tay 1 mã QR cho phiếu đang chọn.
  ///
  /// Bloc tự nhận diện mã đó là mã sản phẩm hay mã vị trí rồi ghi nhận
  /// vào đúng ô tương ứng — người dùng không cần chọn trước loại mã.
  const factory BorrowReturnQrEvent.scanQr({
    required int itemId,
    required String code,
  }) = _ScanQr;

  /// Đăng ký trả toàn bộ sản phẩm đã xác nhận.
  const factory BorrowReturnQrEvent.submit() = _Submit;
}
