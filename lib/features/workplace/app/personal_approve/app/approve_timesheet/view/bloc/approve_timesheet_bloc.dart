import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../../../base/bloc/index.dart';
import '../../../../../../../../base/network/errors/error.dart';
import '../../../../../../../../base/network/errors/extension.dart';
import '../../../../../../../../common/logger/index.dart';
import '../../data/datasource/models/approve_timesheet_model.dart';
import '../../data/repository/approve_timesheet_repo.dart';
import '../widgets/approve_timesheet_tbp_status.dart';

part 'approve_timesheet_event.dart';
part 'approve_timesheet_state.dart';
part 'approve_timesheet_bloc.g.dart';
part 'approve_timesheet_bloc.freezed.dart';

@injectable
class ApproveTimesheetBloc
    extends BaseBloc<ApproveTimesheetEvent, ApproveTimesheetState> {
  final LogUtils _log;
  final ApproveTimesheetRepo _approveTimesheetRepo;

  ApproveTimesheetBloc(this._approveTimesheetRepo, this._log)
      : super(ApproveTimesheetState.init()) {
    on<ApproveTimesheetEvent>((event, emit) async {
      await event.when(
        init: (role, employeeId, status, tType) =>
            _onInit(emit, role, employeeId, status, tType),
        toggleSelectionMode: () => _onToggleSelectionMode(emit),
        toggleSelection: (id) => _onToggleSelection(emit, id),
        toggleSelectGroup: (tType) => _onToggleSelectGroup(emit, tType),
        toggleSelectAll: () => _onToggleSelectAll(emit),
        setSelectionByTypes: (tTypes) =>
            _onSetSelectionByTypes(emit, tTypes),
        setFilterTTypes: (tTypes) => _onSetFilterTTypes(emit, tTypes),
        setFilterStatus: (status) => _onSetFilterStatus(emit, status),
        setDateRange: (dateStart, dateEnd) =>
            _onSetDateRange(emit, dateStart, dateEnd),
        clearSelection: () => _onClearSelection(emit),
        seniorApprove: () => _onSeniorApprove(emit),
        seniorUnapprove: () => _onSeniorUnapprove(emit),
        seniorDecline: (reason) => _onSeniorDecline(emit, reason),
        tbpApprove: () => _onTbpApprove(emit),
        tbpUnapprove: () => _onTbpUnapprove(emit),
        tbpDecline: (reason) => _onTbpDecline(emit, reason),
        tbpSeniorBypassApprove: (items, isApproved) =>
            _onTbpSeniorBypassApprove(emit, items, isApproved),
      );
    });
  }

  Future<void> _onInit(
    Emitter<ApproveTimesheetState> emit,
    ApproveTimesheetRole role,
    int? employeeId,
    ApproveTbpStatus? status,
    int? tType,
  ) async {
    emit(state.copyWith(
      status: BaseStateStatus.loading,
      role: role,
      filteredStatus: status,
      // Chỉ set initialTType nếu caller truyền vào (>0) — tránh reset
      // khi reload do đổi filter Status.
      initialTType: (tType != null && tType > 0) ? tType : state.initialTType,
    ));

    final effectiveTType = (tType != null && tType > 0)
        ? tType
        : state.initialTType;

    if (role == ApproveTimesheetRole.tbp) {
      await _initTbp(emit, employeeId, effectiveTType, status);
    } else {
      await _initSenior(emit);
    }
  }

  Future<void> _initSenior(Emitter<ApproveTimesheetState> emit) async {
    final seniorResult = await _approveTimesheetRepo.getApproveSeniorInfo();

    if (emit.isDone) return;

    final seniorId = seniorResult.fold(
      (error) => null,
      (list) => list.isNotEmpty ? list.first.leaderId : null,
    );

    if (seniorId == null) {
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: 'Không lấy được thông tin Senior',
        ),
      );
      return;
    }

    final payload = _buildApprovePayload(
      seniorId: seniorId,
      approvedTpEmployeeId: 0,
    );

    final result = await _approveTimesheetRepo.getApproveTimesheet(
      payload: payload,
    );

    if (emit.isDone) return;

    result.fold(
      (error) => emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ),
      ),
      (items) => emit(
        state.copyWith(
          status: BaseStateStatus.success,
          items: items,
          seniorId: seniorId,
        ),
      ),
    );
  }

  Future<void> _initTbp(
    Emitter<ApproveTimesheetState> emit,
    int? employeeId,
    int? tType,
    ApproveTbpStatus? status,
  ) async {
    if (employeeId == null) {
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: 'Không lấy được thông tin TBP',
        ),
      );
      return;
    }

    // TBP lấy thông tin Senior để dùng khi bypass-duyệt phiếu Senior chưa duyệt.
    final seniorResult = await _approveTimesheetRepo.getApproveSeniorInfo();

    if (emit.isDone) return;

    final seniorId = seniorResult.fold(
      (error) => null,
      (list) => list.isNotEmpty ? list.first.leaderId : null,
    );

    final payload = _buildApprovePayload(
      seniorId: seniorId ?? 0,
      approvedTpEmployeeId: employeeId,
      tType: tType,
      status: status,
    );

    final result = await _approveTimesheetRepo.getApproveTimesheet(
      payload: payload,
    );

    if (emit.isDone) return;

    result.fold(
      (error) => emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ),
      ),
      (items) => emit(
        state.copyWith(
          status: BaseStateStatus.success,
          // Lọc thêm client-side theo trạng thái TBP — API có thể trả về
          // rộng hơn trạng thái đã yêu cầu.
          items: filterItemsByTbpStatus(items, status),
          tbpApproverEmployeeId: employeeId,
          seniorId: seniorId,
        ),
      ),
    );
  }

  /// Build payload chung cho cả Senior và TBP — chỉ khác `IDApprovedTP`.
  ///
  /// `tType` (optional): filter API theo một loại phiếu cụ thể (1..9).
  /// `null` / `0` → lấy tất cả các loại.
  ///
  /// `status`: trạng thái duyệt TBP cần lọc (chỉ TBP dùng). `null` → không
  /// lọc (`-1` = tất cả).
  ///
  /// `dateStart` / `dateEnd`: khoảng ngày lọc dữ liệu. Lấy từ state nếu
  /// user đã chọn qua `DateRangePicker`; fallback về tháng hiện tại.
  Map<String, dynamic> _buildApprovePayload({
    required int seniorId,
    required int approvedTpEmployeeId,
    ApproveTbpStatus? status,
    int? tType,
  }) {
    final startOfMonth = ApproveTimesheetState.defaultDateStart();
    final endOfMonth = ApproveTimesheetState.defaultDateEnd();
    final dateStart = state.dateStart ?? startOfMonth;
    // End-of-day cho dateEnd: nếu user chọn end < 23:59:59, ta vẫn gửi
    // 23:59:59 để bao trọn ngày (giống pattern ở accountant_screen).
    final rawDateEnd = state.dateEnd ?? endOfMonth;
    final dateEnd = DateTime(
      rawDateEnd.year,
      rawDateEnd.month,
      rawDateEnd.day,
      23,
      59,
      59,
    );
    return {
      "FilterText": "",
      "DateStart": dateStart.toUtc().toIso8601String(),
      "DateEnd": dateEnd.toUtc().toIso8601String(),
      "IDApprovedTP": approvedTpEmployeeId,
      "Status": status?.value ?? -1,
      "DeleteFlag": 0,
      "EmployeeID": 0,
      "TType": tType ?? 0,
      "StatusSenior": -1,
      "StatusHR": -1,
      "StatusBGD": -1,
      "UserTeamID": 0,
      "SeniorID": seniorId,
    };
  }

  Future<void> _onSeniorApprove(Emitter<ApproveTimesheetState> emit) async {
    if (state.seniorId == null || state.selectedIds.isEmpty) return;
    emit(state.copyWith(isSeniorApproving: true));
    final result = await _approveTimesheetRepo.approveSenior(
      items: state.selectedItems,
      isApproved: true,
      seniorId: state.seniorId!,
    );
    _onBatchResult(emit, result, isSeniorFlow: true);
  }

  Future<void> _onSeniorUnapprove(Emitter<ApproveTimesheetState> emit) async {
    if (state.seniorId == null || state.selectedIds.isEmpty) return;
    emit(state.copyWith(isSeniorApproving: true));
    final result = await _approveTimesheetRepo.approveSenior(
      items: state.selectedItems,
      isApproved: false,
      seniorId: state.seniorId!,
    );
    _onBatchResult(emit, result, isSeniorFlow: true);
  }

  Future<void> _onSeniorDecline(
    Emitter<ApproveTimesheetState> emit,
    String reason,
  ) async {
    if (state.seniorId == null || state.selectedIds.isEmpty) return;
    emit(state.copyWith(isSeniorApproving: true));
    final result = await _approveTimesheetRepo.declineSenior(
      items: state.selectedItems,
      seniorId: state.seniorId!,
      reason: reason,
    );
    _onBatchResult(emit, result, isSeniorFlow: true);
  }

  Future<void> _onTbpApprove(Emitter<ApproveTimesheetState> emit) async {
    if (state.tbpApproverEmployeeId == null || state.selectedIds.isEmpty) {
      return;
    }
    emit(state.copyWith(isTbpApproving: true));
    final result = await _approveTimesheetRepo.approveTBP(
      items: state.selectedItems,
      isApproved: true,
      approverEmployeeId: state.tbpApproverEmployeeId,
    );
    _onBatchResult(emit, result, isSeniorFlow: false);
  }

  Future<void> _onTbpUnapprove(Emitter<ApproveTimesheetState> emit) async {
    if (state.tbpApproverEmployeeId == null || state.selectedIds.isEmpty) {
      return;
    }
    emit(state.copyWith(isTbpApproving: true));
    final result = await _approveTimesheetRepo.approveTBP(
      items: state.selectedItems,
      isApproved: false,
      approverEmployeeId: state.tbpApproverEmployeeId,
    );
    _onBatchResult(emit, result, isSeniorFlow: false);
  }

  Future<void> _onTbpDecline(
    Emitter<ApproveTimesheetState> emit,
    String reason,
  ) async {
    if (state.tbpApproverEmployeeId == null || state.selectedIds.isEmpty) {
      return;
    }
    emit(state.copyWith(isTbpApproving: true));
    final result = await _approveTimesheetRepo.declineTBP(
      items: state.selectedItems,
      reason: reason,
      approverEmployeeId: state.tbpApproverEmployeeId,
    );
    _onBatchResult(emit, result, isSeniorFlow: false);
  }

  /// Bypass Senior: duyệt Senior hộ cho các phiếu user chọn (chưa Senior duyệt)
  /// → submit `/approve-senior-new` với IsSeniorApproved=true → reload → submit TBP approve.
  Future<void> _onTbpSeniorBypassApprove(
    Emitter<ApproveTimesheetState> emit,
    List<ApproveTimesheetItem> items,
    bool isApproved,
  ) async {
    if (items.isEmpty) {
      emit(state.copyWith(
        status: BaseStateStatus.failed,
        message: 'Không có bản ghi nào để duyệt hộ Senior',
      ));
      return;
    }
    // TBP user có thể không có Senior trực tiếp → fallback về 0 để vẫn
    // gửi được request bypass (server cho phép `ApprovedSeniorID = 0`).
    final seniorId = state.seniorId ?? 0;
    emit(state.copyWith(isTbpApproving: true));
    final seniorResult = await _approveTimesheetRepo.approveSenior(
      items: items,
      isApproved: true,
      seniorId: seniorId,
    );

    // Phải xử lý 2 nhánh ĐỒNG BỘ trong handler async để bloc không
    // bị `_isCompleted` khi closure gọi `emit` (qua `_onBatchResult`)
    // sau khi handler đã kết thúc.
    var seniorSucceeded = true;
    seniorResult.fold(
      (error) {
        seniorSucceeded = false;
        if (emit.isDone) return;
        emit(state.copyWith(
          isTbpApproving: false,
          status: BaseStateStatus.failed,
          message: error.getErrorMessage,
        ));
      },
      (_) {},
    );
    if (!seniorSucceeded) return;
    if (emit.isDone) return;

    // Sau khi bypass thành công, submit TBP approve/unapprove
    final tbpResult = await _approveTimesheetRepo.approveTBP(
      items: items,
      isApproved: isApproved,
      approverEmployeeId: state.tbpApproverEmployeeId,
    );
    if (emit.isDone) return;
    _onBatchResult(emit, tbpResult, isSeniorFlow: false);
  }

  _onBatchResult(
    Emitter<ApproveTimesheetState> emit,
    Either<BaseError, bool> result, {
    required bool isSeniorFlow,
  }) {
    result.fold(
      (error) => emit(state.copyWith(
        isSeniorApproving: isSeniorFlow ? false : state.isSeniorApproving,
        isTbpApproving: isSeniorFlow ? state.isTbpApproving : false,
        status: BaseStateStatus.failed,
        message: error.getErrorMessage,
      )),
      (_) {
        final remaining = state.items
                ?.where((e) => !state.selectedIds.contains(e.id))
                .toList() ??
            [];
        emit(state.copyWith(
          isSeniorApproving: isSeniorFlow ? false : state.isSeniorApproving,
          isTbpApproving: isSeniorFlow ? state.isTbpApproving : false,
          status: BaseStateStatus.success,
          items: remaining,
          selectedIds: const <int>{},
          selectionMode: false,
        ));
        add(ApproveTimesheetEvent.init(
          role: state.role,
          employeeId: state.tbpApproverEmployeeId,
          status: state.filteredStatus,
          tType: state.initialTType,
        ));
      },
    );
  }

  Future<void> _onToggleSelectionMode(
      Emitter<ApproveTimesheetState> emit) async {
    final nextMode = !state.selectionMode;
    emit(state.copyWith(
      selectionMode: nextMode,
      selectedIds: nextMode ? state.selectedIds : const <int>{},
    ));
  }

  Future<void> _onToggleSelection(
    Emitter<ApproveTimesheetState> emit,
    int id,
  ) async {
    final next = Set<int>.from(state.selectedIds);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    final nextMode = state.selectionMode || next.isNotEmpty;
    emit(state.copyWith(
      selectedIds: next,
      selectionMode: nextMode,
    ));
  }

  Future<void> _onToggleSelectGroup(
    Emitter<ApproveTimesheetState> emit,
    int tType,
  ) async {
    final list = state.items?.where((e) => e.tType == tType) ?? const [];
    final ids = list.where((e) => e.id != null).map((e) => e.id!).toList();
    if (ids.isEmpty) return;

    final next = Set<int>.from(state.selectedIds);
    final allSelected = ids.every(next.contains);
    if (allSelected) {
      next.removeAll(ids);
    } else {
      next.addAll(ids);
    }
    emit(state.copyWith(
      selectedIds: next,
      selectionMode: true,
    ));
  }

  Future<void> _onToggleSelectAll(
      Emitter<ApproveTimesheetState> emit) async {
    final next = Set<int>.from(state.selectedIds);
    if (state.isAllSelected) {
      next.clear();
    } else {
      final ids = state.items
              ?.where((e) => e.id != null)
              .map((e) => e.id!) ??
          const Iterable<int>.empty();
      next.addAll(ids);
    }
    emit(state.copyWith(
      selectedIds: next,
      selectionMode: next.isNotEmpty,
    ));
  }

  Future<void> _onClearSelection(
      Emitter<ApproveTimesheetState> emit) async {
    emit(state.copyWith(
      selectedIds: const <int>{},
      selectionMode: false,
    ));
  }

  Future<void> _onSetSelectionByTypes(
    Emitter<ApproveTimesheetState> emit,
    Set<int> tTypes,
  ) async {
    final items = state.items ?? const <ApproveTimesheetItem>[];
    final Set<int> next = {};
    for (final t in tTypes) {
      for (final e in items) {
        if (e.tType == t && e.id != null) next.add(e.id!);
      }
    }
    emit(state.copyWith(
      selectedIds: next,
      selectionMode: next.isNotEmpty,
    ));
  }

  Future<void> _onSetFilterTTypes(
    Emitter<ApproveTimesheetState> emit,
    Set<int> tTypes,
  ) async {
    emit(state.copyWith(filteredTTypes: tTypes));
  }

  Future<void> _onSetFilterStatus(
    Emitter<ApproveTimesheetState> emit,
    ApproveTbpStatus? status,
  ) async {
    emit(state.copyWith(filteredStatus: status));
    add(ApproveTimesheetEvent.init(
      role: state.role,
      employeeId: state.tbpApproverEmployeeId,
      status: status,
      tType: state.initialTType,
    ));
  }

  /// Cập nhật khoảng ngày lọc và reload danh sách.
  ///
  /// Flow:
  /// 1. Set `dateStart` / `dateEnd` lên state.
  /// 2. Re-dispatch `init` để bloc tự build payload mới (qua
  ///    `_buildApprovePayload` đọc từ state) và gọi lại API.
  Future<void> _onSetDateRange(
    Emitter<ApproveTimesheetState> emit,
    DateTime dateStart,
    DateTime dateEnd,
  ) async {
    emit(state.copyWith(dateStart: dateStart, dateEnd: dateEnd));
    add(ApproveTimesheetEvent.init(
      role: state.role,
      employeeId: state.tbpApproverEmployeeId,
      status: state.filteredStatus,
      tType: state.initialTType,
    ));
  }
}
