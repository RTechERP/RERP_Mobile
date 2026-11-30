part of 'approve_partlist_project_bloc.dart';

@freezed
class ApprovePartListProjectEvent with _$ApprovePartListProjectEvent {
  /// Tải danh sách dự án.
  const factory ApprovePartListProjectEvent.init() = _Init;

  /// Tải lại danh sách dự án.
  const factory ApprovePartListProjectEvent.refresh() = _Refresh;
}
