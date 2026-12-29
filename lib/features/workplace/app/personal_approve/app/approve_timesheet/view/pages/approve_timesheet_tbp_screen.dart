import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../base/bloc/bloc_status.dart';
import '../../../../../../../../base/widgets/base_scaffold.dart';
import '../../../../../../../../base/widgets/base_widget.dart';
import '../../../../../../../../common/app_theme/index.dart';
import '../../../../../../../../common/utils/dialog/dialog_service.dart';
import '../../../../../../../../common/utils/navigation/navigation_utils.dart';
import '../../../../../../../../common/utils/snack_bar_helper.dart';
import '../../../../../../../../common/widgets/date_range_picker.dart';
import '../../../../../../../../routes/route_names.dart';
import '../../../../../../../auth/data/repository/auth_repository.dart';
import '../../../../../reg_general/view/pages/rental_vehicle/view/widgets/list_header.dart';
import '../../../../view/pages/personal_approve_timesheet_menu_screen.dart';

import '../../data/datasource/models/approve_timesheet_model.dart';
import '../bloc/approve_timesheet_bloc.dart';
import '../widgets/approve_timesheet_section.dart';
import '../widgets/approve_timesheet_selection_bar.dart';
import '../widgets/approve_timesheet_tbp_status.dart';

/// Màn hình TBP duyệt phiếu.
///
/// Khác Senior:
/// - Submit qua `/approve-tbp-new` (ghi `IsApprovedTP` + `IDApprovedTP`).
/// - Có cảnh báo khi chọn phiếu Senior chưa duyệt + bottom sheet bypass.
/// - Không ẩn TType nào (hiển thị tất cả nhóm).
class ApproveTimesheetTbpScreen extends StatefulWidget {
  const ApproveTimesheetTbpScreen({super.key, this.initialTType});

  /// `TType` ban đầu (từ menu Phê duyệt). Khi có giá trị (>0),
  /// API `getApproveTimesheet` sẽ chỉ trả về phiếu của loại đó.
  /// `null` → lấy tất cả các loại (TBP xem toàn bộ).
  final int? initialTType;

  @override
  State<ApproveTimesheetTbpScreen> createState() =>
      _ApproveTimesheetTbpScreenState();
}

class _ApproveTimesheetTbpScreenState
    extends
        BaseState<
            ApproveTimesheetTbpScreen,
            ApproveTimesheetEvent,
            ApproveTimesheetState,
            ApproveTimesheetBloc
        > {
  int? _approverEmployeeId;

  /// Action hàng loạt mà user vừa dispatch — dùng để chọn câu thông báo
  /// trong `listener` khi bloc chuyển `isTbpApproving: true → false`.
  _TbpBulkAction? _lastTbpAction;

  /// Snapshot cờ `isTbpApproving` của lần `listener` trước — để nhận
  /// diện transition `true → false` (kết thúc một lần duyệt TBP).
  bool _wasTbpApproving = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  /// Bắt kết quả các thao tác hàng loạt của TBP (duyệt / huỷ / từ chối / bypass).
  ///
  /// Bloc không lưu "action" cuối cùng, nên màn hình tự track bằng
  /// `_lastTbpAction` và nhận diện qua transition `isTbpApproving:
  /// true → false` (kèm `status`).
  @override
  void listener(BuildContext context, ApproveTimesheetState state) {
    final isApproving = state.isTbpApproving;
    final lastAction = _lastTbpAction;
    final wasApproving = _wasTbpApproving;
    _wasTbpApproving = isApproving;

    // Chỉ xử lý khi vừa kết thúc một lần duyệt TBP
    // (transition `isTbpApproving: true → false`).
    if (!wasApproving || isApproving || lastAction == null) return;
    _lastTbpAction = null;

    final isSuccess = state.status == BaseStateStatus.success;
    final isFailed = state.status == BaseStateStatus.failed;
    if (!isSuccess && !isFailed) return;

    final type = isSuccess ? SnackBarType.success : SnackBarType.error;
    final message =
        isSuccess ? _successMessage(lastAction) : (state.message ?? '');
    if (message.isEmpty) return;
    showMessage(context, message, type: type);
  }

  String _successMessage(_TbpBulkAction action) {
    switch (action) {
      case _TbpBulkAction.approve:
        return 'Duyệt thành công';
      case _TbpBulkAction.unapprove:
        return 'Huỷ duyệt thành công';
      case _TbpBulkAction.decline:
        return 'Từ chối thành công';
      case _TbpBulkAction.bypass:
        return 'Duyệt hộ Senior thành công';
    }
  }

  Future<void> _bootstrap() async {
    final user = await AuthRepository.getCurrentUser();
    if (!mounted) return;
    final empId = user?.employeeId ?? 0;
    setState(() => _approverEmployeeId = empId);
    if (empId == 0) return;
    bloc.add(ApproveTimesheetEvent.init(
      role: ApproveTimesheetRole.tbp,
      employeeId: empId,
      status: ApproveTbpStatus.waiting,
      tType: widget.initialTType,
    ));
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: blocBuilder(
          (context, state) {
            final label = widget.initialTType != null
                ? personalApproveTimesheetLabelOf(widget.initialTType!)
                : null;
            return Text(
              label ?? 'Đơn cần duyệt',
              style: AppStyles.headingTitle2,
            );
          },
        ),
        onBackTap: () => onBack(context),
        actions: [
          IconButton(
            tooltip: 'Chọn khoảng ngày',
            onPressed: () => _openDateRangePicker(context),
            icon: Icon(
              Icons.calendar_month,
              color: AppColors.primaryERP,
            ),
          ),
          IconButton(
            tooltip: 'Lọc',
            onPressed: () => _openFilterSheet(context, bloc.state),
            icon: Icon(
              Icons.filter_list_alt,
              // Màn TBP mặc định lọc "Chờ duyệt" → chỉ highlight icon khi
              // user đổi sang trạng thái khác.
              color: (bloc.state.filteredStatus != null &&
                      bloc.state.filteredStatus != ApproveTbpStatus.waiting)
                  ? AppColors.primaryERP
                  : Colors.grey,
            ),
          ),
          blocBuilder(
            (context, state) {
              if (state.totalCount == 0) {
                return const SizedBox.shrink();
              }
              final allSelected = state.isAllSelected;
              final selectedCount = state.selectedIds.length;
              if (allSelected) {
                return TextButton(
                  onPressed: () => bloc.add(
                    const ApproveTimesheetEvent.clearSelection(),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Bỏ chọn ($selectedCount)',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryERP,
                    ),
                  ),
                );
              }
              return IconButton(
                tooltip: 'Chọn tất cả',
                onPressed: () => bloc.add(
                  const ApproveTimesheetEvent.toggleSelectAll(),
                ),
                icon: const Icon(
                  Icons.checklist_rounded,
                  color: AppColors.primaryERP,
                ),
              );
            },
          ),
        ],
      ),
      body: _approverEmployeeId == null
          ? const Center(child: CircularProgressIndicator())
          : blocBuilder((context, state) => Column(
                children: [
                  Expanded(child: _buildBody(state)),
                  state.selectedIds.isEmpty
                      ? const SizedBox.shrink()
                      : ApproveTimesheetSelectionBar(
                          selectedCount: state.selectedIds.length,
                          totalCount: state.totalCount,
                          isAllSelected: state.isAllSelected,
                          onSelectAll: () => bloc.add(
                            state.isAllSelected
                                ? const ApproveTimesheetEvent.clearSelection()
                                : const ApproveTimesheetEvent.toggleSelectAll(),
                          ),
                          onApprove: () => _confirmAndDispatch(
                            context,
                            count: state.selectedIds.length,
                            action: TbpAction.approve,
                            state: state,
                          ),
                          onUnapprove: () => _confirmAndDispatch(
                            context,
                            count: state.selectedIds.length,
                            action: TbpAction.unapprove,
                            state: state,
                          ),
                          onDecline: () => _handleDecline(
                            context,
                            count: state.selectedIds.length,
                          ),
                        ),
                ],
              )),
    );
  }

  Widget _buildBody(ApproveTimesheetState state) {
    switch (state.status) {
      case BaseStateStatus.init:
      case BaseStateStatus.idle:
        return const SizedBox(height: 200);
      case BaseStateStatus.loading:
        return const SizedBox(
          height: 200,
          child: Center(child: CircularProgressIndicator()),
        );
      case BaseStateStatus.success:
      case BaseStateStatus.loadMoreSuccess:
        return _buildList(state);
      case BaseStateStatus.failed:
        return SizedBox(
          height: 200,
          child: Center(child: Text(state.message ?? 'Error')),
        );
      default:
        return const SizedBox(height: 200);
    }
  }

  /// TBP hiển thị tất cả nhóm — không ẩn TType nào.
  List<({String typeText, int tType, int count, List<ApproveTimesheetItem> items})>
      _groupByType(List<ApproveTimesheetItem> items) {
    final order = <int>[];
    final map = <int, List<ApproveTimesheetItem>>{};
    for (final item in items) {
      final key = item.tType ?? 0;
      if (!map.containsKey(key)) order.add(key);
      map.putIfAbsent(key, () => []).add(item);
    }
    return [
      for (final k in order)
        (
          typeText: map[k]!.first.typeText?.isNotEmpty == true
              ? map[k]!.first.typeText!
              : 'Khác',
          tType: k,
          count: map[k]!.length,
          items: map[k]!,
        ),
    ];
  }

  Widget _buildList(ApproveTimesheetState state) {
    final items = state.items ?? const [];
    if (items.isEmpty) {
      return const Center(child: Text('Không có phiếu cần duyệt'));
    }

    final groups = _groupByType(items);

    final filteredGroups = state.filteredTTypes.isEmpty
        ? groups
        : groups.where((g) => state.filteredTTypes.contains(g.tType)).toList();

    if (filteredGroups.isEmpty) {
      return const Center(child: Text('Không có phiếu cần duyệt'));
    }

    return Column(
      children: [
        ListHeader(
          total: state.totalCount,
          dateStart: state.dateStart ?? ApproveTimesheetState.defaultDateStart(),
          dateEnd: state.dateEnd ?? ApproveTimesheetState.defaultDateEnd(),
          isSearching: false,
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: filteredGroups.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final g = filteredGroups[index];
              return ApproveTimesheetSection(
                items: g.items,
                selectedIds: state.selectedIds,
                showSeniorStage: false,
                onItemTap: (item) => _openDetail(item),
                onItemCheckboxTap: (item) => _toggleSelection(item),
              );
            },
          ),
        ),
      ],
    );
  }

  void _toggleSelection(ApproveTimesheetItem item) {
    final id = item.id;
    if (id != null) {
      bloc.add(ApproveTimesheetEvent.toggleSelection(id));
    }
  }

  /// Mở màn detail cho phiếu TBP.
  /// Truyền role qua extra để detail screen quyết định event Senior/TBP,
  /// không phụ thuộc state.role của bloc (tránh race khi user bấm nút
  /// trước khi bloc init xong).
  /// Mở màn chi tiết. Đợi kết quả trả về: `true` → reload danh sách
  /// (detail đã duyệt / huỷ / từ chối thành công).
  Future<void> _openDetail(ApproveTimesheetItem item) async {
    final changed = await context.push<bool>(
      RouteNames.personalApproveTimesheetDetail,
      extra: (item, ApproveTimesheetRole.tbp),
    );
    if (changed == true) {
      bloc.add(ApproveTimesheetEvent.init(
        role: ApproveTimesheetRole.tbp,
        employeeId: _approverEmployeeId,
        status: bloc.state.filteredStatus,
      ));
    }
  }

  /// Xác nhận TBP duyệt / huỷ duyệt:
  /// - Chỉ hiện dialog + bottom sheet khi action = approve (duyệt).
  /// - Huỷ duyệt / từ chối → submit thẳng không cần xác nhận Senior.
  /// - Dialog hiển thị số đã/chưa duyệt Senior với màu khác nhau.
  /// - Senior đã duyệt → submit TBP approve ngay sau khi confirm.
  /// - Senior chưa duyệt → mở bottom sheet tick chọn để duyệt hộ.
  Future<void> _confirmAndDispatch(
    BuildContext context, {
    required int count,
    required TbpAction action,
    required ApproveTimesheetState state,
  }) async {
    final isApproved = action == TbpAction.approve;
    final selected = state.selectedItems;

    // Huỷ duyệt → kiểm tra trạng thái trước
    if (!isApproved) {
      final approvedItems = selected.where((e) => (e.isApprovedTP ?? 0) != 0).toList();

      // Tất cả đều đang chờ duyệt → không hợp lệ
      if (approvedItems.isEmpty) {
        DialogService.showMessage(
          context: context,
          message: 'Không có bản ghi nào hợp lệ để huỷ duyệt',
        );
        return;
      }

      // Có bản ghi đã duyệt → confirm dialog
      final confirmed = await DialogService.showConfirmDialog(
        context: context,
        title: 'Huỷ duyệt',
        message: 'Bạn có muốn huỷ duyệt $count bản ghi này không?',
      );
      if (!confirmed) return;

      _lastTbpAction = _TbpBulkAction.unapprove;
      bloc.add(const ApproveTimesheetEvent.tbpUnapprove());
      return;
    }

    // Duyệt → dialog thông báo Senior
    final seniorApproved = selected.where((e) => (e.isSeniorApproved ?? 0) == 1).toList();
    final notSeniorApproved = selected.where((e) => (e.isSeniorApproved ?? 0) != 1).toList();

    // Chỉ có phiếu Senior chưa duyệt → bỏ qua confirm dialog,
    // mở thẳng bottom sheet tick chọn để duyệt hộ.
    if (seniorApproved.isEmpty) {
      await _openBypassSheet(context, notSeniorApproved);
      return;
    }

    final confirmed = await DialogService.showConfirmTBPApprove(
      context: context,
      count: count,
      isApproved: isApproved,
      seniorApprovedCount: seniorApproved.length,
      notSeniorApprovedCount: notSeniorApproved.length,
    );
    if (!confirmed) return;

    // Senior đã duyệt → submit TBP ngay với selection = đúng nhóm đó
    // (tránh _onBatchResult filter nhầm sang nhóm chưa Senior duyệt).
    _lastTbpAction = _TbpBulkAction.approve;
    bloc.add(const ApproveTimesheetEvent.clearSelection());
    for (final id in seniorApproved.where((e) => e.id != null).map((e) => e.id!)) {
      bloc.add(ApproveTimesheetEvent.toggleSelection(id));
    }
    bloc.add(const ApproveTimesheetEvent.tbpApprove());

    // Senior chưa duyệt → mở sheet tick chọn để duyệt hộ.
    if (notSeniorApproved.isNotEmpty) {
      await _openBypassSheet(context, notSeniorApproved);
    }
  }

  Future<void> _openBypassSheet(
    BuildContext context,
    List<ApproveTimesheetItem> items,
  ) async {
    final result = await showModalBottomSheet<_BypassSheetResult>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => _SeniorBypassSheet(items: items),
    );

    if (result == null || result.selected.isEmpty) return;

    // Set selection đúng về các ids vừa tick trong sheet, để bloc
    // `_onBatchResult` filter `state.items` đúng sau khi TBP success
    // (tránh xoá nhầm những phiếu đã duyệt ở flow trước đó).
    _lastTbpAction = _TbpBulkAction.bypass;
    final selected = result.selectAll ? items : result.selected;
    bloc.add(const ApproveTimesheetEvent.clearSelection());
    for (final id in selected.where((e) => e.id != null).map((e) => e.id!)) {
      bloc.add(ApproveTimesheetEvent.toggleSelection(id));
    }

    if (result.selectAll) {
      bloc.add(ApproveTimesheetEvent.tbpSeniorBypassApprove(items, true));
    } else {
      bloc.add(ApproveTimesheetEvent.tbpSeniorBypassApprove(result.selected, true));
    }
  }

  Future<void> _handleDecline(
    BuildContext context, {
    required int count,
  }) async {
    final reason = await DialogService.showTBPDeclineReason(
      context: context,
      count: count,
    );
    if (reason == null || reason.trim().isEmpty) return;
    _lastTbpAction = _TbpBulkAction.decline;
    bloc.add(ApproveTimesheetEvent.tbpDecline(reason.trim()));
  }

  /// Mở `DateRangePicker` để user chọn khoảng ngày lọc dữ liệu.
  ///
  /// Apply → dispatch `setDateRange` → bloc set state + tự động reload.
  Future<void> _openDateRangePicker(BuildContext context) async {
    final initialStart = bloc.state.dateStart ??
        ApproveTimesheetState.defaultDateStart();
    final initialEnd =
        bloc.state.dateEnd ?? ApproveTimesheetState.defaultDateEnd();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DateRangePicker(
        initialStart: initialStart,
        initialEnd: initialEnd,
        onApply: (start, end) {
          bloc.add(
            ApproveTimesheetEvent.setDateRange(
              dateStart: DateTime(start.year, start.month, start.day),
              dateEnd: DateTime(end.year, end.month, end.day),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openFilterSheet(
    BuildContext context,
    ApproveTimesheetState state,
  ) async {
    final result = await showModalBottomSheet<_FilterResult>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return _FilterSheet(initialStatus: state.filteredStatus);
      },
    );

    if (result == null) return;

    if (result.statusChanged && result.status != state.filteredStatus) {
      bloc.add(ApproveTimesheetEvent.setFilterStatus(result.status));
    }
  }
}

enum TbpAction { approve, unapprove }

/// Action hàng loạt TBP — dùng nội bộ để nhớ thao tác user vừa gửi và
/// hiển thị thông báo phù hợp khi bloc trả về `success` / `failed`.
enum _TbpBulkAction { approve, unapprove, decline, bypass }

// ===== Filter sheet (trạng thái TBP) =====

class _FilterResult {
  final ApproveTbpStatus? status;
  final bool statusChanged;

  _FilterResult({
    required this.status,
    required this.statusChanged,
  });
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.initialStatus});

  final ApproveTbpStatus? initialStatus;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  /// Trạng thái TBP đang chọn. `null` → không lọc (tất cả).
  late ApproveTbpStatus? _status;

  static const _statusOptions = [
    (value: ApproveTbpStatus.waiting, label: 'Chờ duyệt'),
    (value: ApproveTbpStatus.approved, label: 'Đã duyệt'),
    (value: ApproveTbpStatus.declined, label: 'Từ chối'),
    (value: ApproveTbpStatus.waitingCancel, label: 'Chờ huỷ'),
    (value: ApproveTbpStatus.approvedCanceled, label: 'Đã duyệt huỷ'),
  ];

  @override
  void initState() {
    super.initState();
    _status = widget.initialStatus;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: 12 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Lọc',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Trạng thái
            Text(
              'Trạng thái',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatusChip(
                  label: 'Tất cả',
                  selected: _status == null,
                  onTap: () => setState(() => _status = null),
                ),
                for (final opt in _statusOptions)
                  _StatusChip(
                    label: opt.label,
                    selected: _status == opt.value,
                    onTap: () => setState(() => _status = opt.value),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(
                  _FilterResult(
                    status: _status,
                    statusChanged: _status != widget.initialStatus,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryERP,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'Áp dụng',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryERP : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}


// ===== Senior bypass sheet =====

class _BypassSheetResult {
  const _BypassSheetResult({required this.selected, required this.selectAll});
  final List<ApproveTimesheetItem> selected;
  final bool selectAll;
}

class _SeniorBypassSheet extends StatefulWidget {
  const _SeniorBypassSheet({required this.items});

  final List<ApproveTimesheetItem> items;

  @override
  State<_SeniorBypassSheet> createState() => _SeniorBypassSheetState();
}

class _SeniorBypassSheetState extends State<_SeniorBypassSheet> {
  late final Set<int> _picked = {
    for (final e in widget.items)
      if (e.id != null) e.id!,
  };

  bool get _allSelected => _picked.length == widget.items.length;

  void _toggleAll() {
    setState(() {
      if (_allSelected) {
        _picked.clear();
      } else {
        _picked.addAll(widget.items.where((e) => e.id != null).map((e) => e.id!));
      }
    });
  }

  List<ApproveTimesheetItem> get _selectedItems =>
      widget.items.where((e) => e.id != null && _picked.contains(e.id)).toList();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Text(
              'Danh sách chưa đươc Senior duyệt',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _allSelected,
              onChanged: (_) => _toggleAll(),
              title: Text(
                'Chọn tất cả (${widget.items.length} phiếu)',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            const Divider(height: 1),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: widget.items.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  final id = item.id;
                  if (id == null) return const SizedBox.shrink();
                  final selected = _picked.contains(id);
                  return CheckboxListTile(
                    value: selected,
                    onChanged: (_) {
                      setState(() {
                        if (selected) {
                          _picked.remove(id);
                        } else {
                          _picked.add(id);
                        }
                      });
                    },
                    title: Text(
                      '${item.code ?? ''} - ${item.fullName ?? ''}',
                      style: const TextStyle(fontSize: 13.5),
                    ),
                    subtitle: Text(
                      'Loại: ${item.typeText ?? 'Khác'}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textTertiaryColor,
                      ),
                    ),
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Huỷ'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _picked.isEmpty
                        ? null
                        : () => Navigator.of(context).pop(
                              _BypassSheetResult(selected: _selectedItems, selectAll: false),
                            ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryERP,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      'Duyệt đã chọn',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(
                      _BypassSheetResult(selected: widget.items, selectAll: true),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.stateSuccessColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      'Duyệt tất cả',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
