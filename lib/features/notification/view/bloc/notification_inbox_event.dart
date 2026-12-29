part of 'notification_inbox_bloc.dart';

/// Sự kiện của chuông thông báo.
@freezed
class NotificationInboxEvent with _$NotificationInboxEvent {
  /// Tải số việc cần xử lý lần đầu (có hiện loading).
  const factory NotificationInboxEvent.load() = _Load;

  /// Tải lại ngầm, giữ nguyên số đang hiển thị (không nháy loading).
  const factory NotificationInboxEvent.refresh() = _Refresh;
}
