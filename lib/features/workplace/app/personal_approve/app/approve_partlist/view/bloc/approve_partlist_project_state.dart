part of 'approve_partlist_project_bloc.dart';

/// Trạng thái danh sách dự án của màn "Duyệt partlist".
@CopyWith()
class ApprovePartListProjectState extends BaseBlocState {
  /// Danh sách dự án lấy từ API `/project/get-project-modal`.
  final List<ProjectItem> projects;

  const ApprovePartListProjectState({
    required super.status,
    super.message,
    this.projects = const [],
  });

  factory ApprovePartListProjectState.init() =>
      const ApprovePartListProjectState(
        status: BaseStateStatus.init,
        projects: [],
      );

  @override
  List get props => [status, message, projects];
}
