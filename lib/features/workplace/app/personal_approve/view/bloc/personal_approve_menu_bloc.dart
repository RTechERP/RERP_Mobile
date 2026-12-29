import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../../../base/bloc/index.dart';
import '../../../../../../../../base/network/errors/extension.dart';
import '../../../../../../../../common/logger/index.dart';

import '../../../../../auth/data/repository/auth_repository.dart';
import '../../app/approve_timesheet/data/repository/approve_timesheet_repo.dart';

part 'personal_approve_menu_event.dart';
part 'personal_approve_menu_state.dart';
part 'personal_approve_menu_bloc.g.dart';
part 'personal_approve_menu_bloc.freezed.dart';

/// Bloc cho Personal Approve menu.
///
/// Lưu ý: route Senior/Menu đã được resolve sẵn tại workspace_bloc
/// (cache vào WorkspaceState.personalApproveRoute), bấm trên workspace
/// là vào thẳng — không redirect trong menu này.
///
/// Bloc này load:
/// - Thông tin user (đọc từ cache local, không gọi network).
/// - Số phiếu chờ duyệt theo loại phiếu (badge cho menu "Duyệt công").
///   Gọi API trực tiếp, không cache → số luôn mới nhất.
@injectable
class PersonalApproveMenuBloc
    extends BaseBloc<PersonalApproveMenuEvent, PersonalApproveMenuState> {
  final LogUtils _log;
  final ApproveTimesheetRepo _approveTimesheetRepo;

  PersonalApproveMenuBloc(this._approveTimesheetRepo, this._log)
    : super(PersonalApproveMenuState.init()) {
    on<PersonalApproveMenuEvent>((event, emit) async {
      await event.when(
        init: () => _onInit(emit),
        loadPendingCounts: () => _onLoadPendingCounts(emit),
      );
    });
  }

  Future<void> _onInit(Emitter<PersonalApproveMenuState> emit) async {
    emit(state.copyWith(status: BaseStateStatus.loading));

    // User đã được cache từ workspace_bloc → đọc local, không gọi network.
    final user = await AuthRepository.getCurrentUser(log: _log);

    if (user == null) {
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: 'Không có thông tin người dùng',
        ),
      );
      return;
    }

    _log.logI(
      'PersonalApproveMenu.init: ${user.fullName} (${user.employeeId})',
    );

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        currentUserEmployeeId: user.employeeId,
        currentUserName: user.fullName,
      ),
    );
  }

  /// Load số phiếu chờ duyệt theo từng loại phiếu (badge menu "Duyệt công").
  ///
  /// Gọi endpoint `getApproveQuantityByType` — API trả về danh sách
  /// `{ TType, TypeText, Quantity }` cho toàn bộ loại phiếu trong 1 lần gọi.
  /// Không cache → số luôn mới nhất mỗi khi vào menu.
  Future<void> _onLoadPendingCounts(
    Emitter<PersonalApproveMenuState> emit,
  ) async {
    final employeeId = await _resolveEmployeeId();
    if (emit.isDone) return;

    _log.logI('📊 pendingCounts: employeeId=$employeeId');

    final result = await _approveTimesheetRepo.getApproveQuantityByType(
      employeeId: employeeId,
    );
    if (emit.isDone) return;

    result.fold(
      (error) => emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ),
      ),
      (items) {
        // Mỗi phần tử là số lượng phiếu chờ duyệt của 1 loại (TType).
        final counts = <int, int>{};
        for (final item in items) {
          final tType = item.tType ?? 0;
          counts[tType] = item.quantity ?? 0;
        }
        _log.logI(
          '✅ pendingCounts: ${counts.length} loại, '
          '${_sumCounts(counts)} phiếu chờ duyệt',
        );
        emit(
          state.copyWith(
            status: BaseStateStatus.success,
            pendingCounts: counts,
            totalPendingCount: _sumCounts(counts),
          ),
        );
      },
    );
  }

  /// Lấy `employeeId` của user hiện tại (đọc từ local cache — không tốn
  /// network).
  Future<int> _resolveEmployeeId() async {
    final user = await AuthRepository.getCurrentUser(log: _log);
    return user?.employeeId ?? 0;
  }

  /// Tổng số phiếu trong map đếm theo TType.
  static int _sumCounts(Map<int, int> counts) {
    var total = 0;
    for (final value in counts.values) {
      total += value;
    }
    return total;
  }
}
