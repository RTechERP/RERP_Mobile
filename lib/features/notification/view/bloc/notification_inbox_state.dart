part of 'notification_inbox_bloc.dart';

/// State của chuông thông báo: danh sách việc cần xử lý theo từng nguồn.
@CopyWith()
class NotificationInboxState extends BaseBlocState {
  /// Các nguồn đang có việc, nhiều việc nhất lên đầu.
  ///
  /// Đây là form chung: dù dữ liệu đến từ API nào thì UI cũng chỉ đọc list
  /// này để hiển thị.
  final List<NotificationInboxItem> items;

  /// Đang gọi API (dùng để chặn bấm liên tiếp).
  final bool isLoading;

  const NotificationInboxState({
    required super.status,
    super.message,
    this.items = const [],
    this.isLoading = false,
  });

  factory NotificationInboxState.init() => const NotificationInboxState(
    status: BaseStateStatus.init,
    items: [],
    isLoading: false,
  );

  /// Tổng số việc cần xử lý, dùng cho badge trên chuông.
  int get totalCount {
    var total = 0;
    for (final item in items) {
      total += item.count;
    }
    return total;
  }

  @override
  List get props => [status, message, items, isLoading];
}
