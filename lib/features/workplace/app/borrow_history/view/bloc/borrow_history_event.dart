part of 'borrow_history_bloc.dart';

@freezed
class BorrowHistoryEvent with _$BorrowHistoryEvent {
  /// Tải (hoặc tải lại) danh sách phiếu mượn của người dùng đang đăng nhập.
  const factory BorrowHistoryEvent.fetch() = _Fetch;

  /// Đổi khoảng ngày lọc và tải lại danh sách.
  const factory BorrowHistoryEvent.changeDateRange({
    required DateTime dateStart,
    required DateTime dateEnd,
  }) = _ChangeDateRange;

  /// Áp dụng toàn bộ bộ lọc (từ khoá + trạng thái) rồi tải lại.
  const factory BorrowHistoryEvent.applyFilter({
    required String keyword,
    required List<int> statuses,
  }) = _ApplyFilter;

  /// Đăng ký trả sản phẩm không cần QR.
  const factory BorrowHistoryEvent.returnWithoutQr({required int historyId}) =
      _ReturnWithoutQr;

  /// Bật / tắt chọn 1 phiếu để đăng ký trả.
  const factory BorrowHistoryEvent.toggleSelection({required int id}) =
      _ToggleSelection;

  /// Chọn tất cả các phiếu đang hiển thị.
  const factory BorrowHistoryEvent.selectAll() = _SelectAll;

  /// Bỏ chọn tất cả.
  const factory BorrowHistoryEvent.clearSelection() = _ClearSelection;

  /// Đăng ký trả tất cả các phiếu đang chọn.
  const factory BorrowHistoryEvent.returnSelected() = _ReturnSelected;
}
