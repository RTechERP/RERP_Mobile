// Trạng thái duyệt TBP của 1 phiếu timesheet — dùng cho bộ lọc ở màn TBP.
//
// Mỗi trạng thái ánh xạ 1 giá trị `Status` gửi lên API
// `/home/get-approve-by-approve-tp` (field `Status`) và được dùng lại để
// lọc client-side trên các cờ trong [ApproveTimesheetItem].
//
// Thứ tự ưu tiên khi suy ra trạng thái từ item:
// 1. Đã huỷ duyệt (`IsCancelTP == 1` và TBP đã duyệt) → [approvedCanceled]
// 2. Chờ huỷ (`IsCancelTP == 1` và TBP chưa duyệt) → [waitingCancel]
// 3. Từ chối (`DecilineApprove == 2`) → [declined]
// 4. Đã duyệt (`IsApprovedTP == 1`) → [approved]
// 5. Còn lại → [waiting]

import '../../data/datasource/models/approve_timesheet_model.dart';

enum ApproveTbpStatus {
  waiting(0, 'Chờ duyệt'),
  approved(1, 'Đã duyệt'),
  declined(2, 'Từ chối'),
  waitingCancel(3, 'Chờ huỷ'),
  approvedCanceled(4, 'Đã duyệt huỷ');

  const ApproveTbpStatus(this.value, this.label);

  /// Giá trị gửi lên API (field `Status`).
  final int value;

  /// Nhãn hiển thị trong bộ lọc.
  final String label;
}

/// Suy ra trạng thái duyệt TBP của 1 phiếu từ các cờ trong item.
///
/// - [isCancelTP] = 1 → phiếu đã bị huỷ duyệt:
///   - TBP đã duyệt trước đó (`IsApprovedTP == 1`) → [ApproveTbpStatus.approvedCanceled]
///   - Chưa duyệt → [ApproveTbpStatus.waitingCancel]
/// - [decilineApprove] = 2 → [ApproveTbpStatus.declined]
/// - [isApprovedTP] = 1 → [ApproveTbpStatus.approved]
/// - Còn lại → [ApproveTbpStatus.waiting]
ApproveTbpStatus resolveApproveTbpStatus(ApproveTimesheetItem item) {
  if ((item.isCancelTP ?? 0) == 1) {
    return (item.isApprovedTP ?? 0) == 1
        ? ApproveTbpStatus.approvedCanceled
        : ApproveTbpStatus.waitingCancel;
  }
  if ((item.decilineApprove ?? 0) == 2) {
    return ApproveTbpStatus.declined;
  }
  if ((item.isApprovedTP ?? 0) == 1) {
    return ApproveTbpStatus.approved;
  }
  return ApproveTbpStatus.waiting;
}

/// Lọc danh sách phiếu theo trạng thái TBP.
///
/// `null` → không lọc (hiển thị tất cả).
List<ApproveTimesheetItem> filterItemsByTbpStatus(
  List<ApproveTimesheetItem> items,
  ApproveTbpStatus? status,
) {
  if (status == null) return items;
  return items
      .where((e) => resolveApproveTbpStatus(e) == status)
      .toList();
}
