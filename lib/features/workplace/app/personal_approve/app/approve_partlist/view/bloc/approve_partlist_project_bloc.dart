import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/data/datasource/model/project_list_model.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/data/repository/project_list_repo.dart';

part 'approve_partlist_project_event.dart';
part 'approve_partlist_project_state.dart';
part 'approve_partlist_project_bloc.g.dart';
part 'approve_partlist_project_bloc.freezed.dart';

/// Bloc lấy danh sách dự án cho màn "Duyệt partlist".
///
/// Gọi API `/project/get-project-modal` (danh sách phẳng, không lọc theo
/// khoảng ngày) vì màn này chỉ cần chọn dự án để duyệt danh mục vật tư.
@injectable
class ApprovePartListProjectBloc
    extends BaseBloc<ApprovePartListProjectEvent, ApprovePartListProjectState> {
  final ProjectListRepo _repo;

  ApprovePartListProjectBloc(this._repo)
    : super(ApprovePartListProjectState.init()) {
    on<ApprovePartListProjectEvent>((event, emit) async {
      await event.when(init: () => _onInit(emit), refresh: () => _onInit(emit));
    });
  }

  Future<void> _onInit(Emitter<ApprovePartListProjectState> emit) async {
    emit(state.copyWith(status: BaseStateStatus.loading));

    final result = await _repo.getProjectModal();

    result.fold(
      (error) => emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ),
      ),
      (data) =>
          emit(state.copyWith(status: BaseStateStatus.success, projects: data)),
    );
  }
}
