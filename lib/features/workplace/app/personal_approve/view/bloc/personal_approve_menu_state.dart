part of 'personal_approve_menu_bloc.dart';

/// State cho Personal Approve menu.
@CopyWith()
class PersonalApproveMenuState extends BaseBlocState {
  /// employeeID của user hiện tại (cache để child screens dùng).
  final int? currentUserEmployeeId;

  /// Tên hiển thị của user hiện tại.
  final String? currentUserName;

  /// Số phiếu chờ duyệt theo `TType` (loại phiếu) — dùng cho badge.
  final Map<int, int> pendingCounts;

  /// Tổng số phiếu chờ duyệt của tất cả loại.
  final int totalPendingCount;

  const PersonalApproveMenuState({
    required super.status,
    super.message,
    this.currentUserEmployeeId,
    this.currentUserName,
    this.pendingCounts = const <int, int>{},
    this.totalPendingCount = 0,
  });

  factory PersonalApproveMenuState.init() =>
      const PersonalApproveMenuState(status: BaseStateStatus.init);

  /// Số phiếu chờ duyệt của 1 loại phiếu (`TType`).
  int countOf(int tType) => pendingCounts[tType] ?? 0;

  @override
  List get props => [
    status,
    message,
    currentUserEmployeeId,
    currentUserName,
    pendingCounts,
    totalPendingCount,
  ];
}
