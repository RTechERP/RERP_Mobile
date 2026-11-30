import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../../../../../../../../../base/bloc/index.dart';
import '../../../../../../../../../base/network/errors/extension.dart';
import '../../../../../../../../../base/widgets/base_scaffold.dart';
import '../../../../../../../../../base/widgets/base_widget.dart';
import '../../../../../../../../../common/app_theme/index.dart';
import '../../../../../../../../../common/enums/index.dart';
import '../../../../../../../../../common/helpers/index.dart';
import '../../../../../../../../../common/helpers/validate_helper.dart';
import '../../../../../../../../../common/utils/snack_bar_helper.dart'
    show SnackBarType;
import '../../../../../../../../../common/widgets/form/index.dart';
import '../../data/datasource/models/overtime_model.dart';
import '../bloc/overtime_bloc.dart';
import '../widgets/overtime_add_constants.dart';
import '../widgets/overtime_slip_form_fields.dart';

class OvertimeAddScreenPage extends StatefulWidget {
  const OvertimeAddScreenPage({super.key});

  @override
  State<OvertimeAddScreenPage> createState() => _OvertimeAddScreenPageState();
}

class _OvertimeAddScreenPageState
    extends BaseState<OvertimeAddScreenPage, OvertimeEvent, OvertimeState,
        OvertimeBloc> {
  final _formKey = GlobalKey<FormBuilderState>();
  bool _autoValidate = false;

  late final DateTime _todayStart;
  late final DateTime _yesterdayStart;
  late final List<String> _slipKeys;
  int _selectedSlipIndex = 0;

  /// Key của picker "Từ"/"Đến" theo từng phiếu — dùng để đẩy lại giá trị
  /// khi ngày đăng ký thay đổi (picker không tự đồng bộ khi `initialValue` đổi).
  final Map<String, GlobalKey<FormDateTimePickerState>> _timeStartPickerKeys = {};
  final Map<String, GlobalKey<FormDateTimePickerState>> _timeEndPickerKeys = {};

  /// Giờ bắt đầu mặc định của từng phiếu, cố định theo ngày tạo phiếu.
  ///
  /// Giữ giá trị này bất biến để `initialValue` của picker không đổi theo ngày
  /// đăng ký — nếu không, `FormDateTimePicker.didUpdateWidget` sẽ tự ghi đè
  /// giờ đã chọn của người dùng. Việc dời ngày do [_onDateRegisterChanged] đảm
  /// nhiệm (giữ giờ phút, chỉ đổi ngày).
  final Map<String, DateTime> _slipDefaultStarts = {};

  GlobalKey<FormDateTimePickerState> _timeStartPickerKey(String slipKey) =>
      _timeStartPickerKeys.putIfAbsent(
        slipKey,
        () => GlobalKey<FormDateTimePickerState>(),
      );

  GlobalKey<FormDateTimePickerState> _timeEndPickerKey(String slipKey) =>
      _timeEndPickerKeys.putIfAbsent(
        slipKey,
        () => GlobalKey<FormDateTimePickerState>(),
      );

  /// Predicate để giới hạn ngày đăng ký chỉ có hôm qua và hôm nay.
  bool _isYesterdayOrToday(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    return !d.isBefore(_yesterdayStart) && !d.isAfter(_todayStart);
  }

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _todayStart = DateTime(now.year, now.month, now.day);
    _yesterdayStart = _todayStart.subtract(const Duration(days: 1));
    _slipKeys = ['k_${now.millisecondsSinceEpoch}'];
    _slipDefaultStarts[_slipKeys.first] = _defaultStartOn(_todayStart);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      bloc.add(const OvertimeEvent.clearSubmitState());
      bloc.add(const OvertimeEvent.initAdd());
    });
  }

  int get _safeSlipIndex {
    if (_slipKeys.isEmpty) return 0;
    if (_selectedSlipIndex < 0) return 0;
    if (_selectedSlipIndex >= _slipKeys.length) return _slipKeys.length - 1;
    return _selectedSlipIndex;
  }

  // ── Date register helper ──────────────────────────────────────────────
  DateTime _getDateRegister() {
    final v = _formKey.currentState?.fields['ot_date_register']?.value;
    if (v is DateTime) return v;
    return _todayStart;
  }

  /// Giờ bắt đầu mặc định (18:00) của một ngày.
  DateTime _defaultStartOn(DateTime day) =>
      DateTime(day.year, day.month, day.day, 18, 0);

  /// Giờ bắt đầu mặc định của phiếu — cố định theo ngày tạo phiếu nên không
  /// bị `initialValue` ghi đè khi ngày đăng ký thay đổi.
  DateTime _defaultSlipTimeStart(String slipKey) =>
      _slipDefaultStarts[slipKey] ?? _defaultStartOn(_getDateRegister());

  /// Khi đổi "Ngày đăng ký" → dời "Từ"/"Đến" của mọi phiếu sang ngày mới,
  /// giữ nguyên giờ phút đã chọn.
  ///
  /// "Đến" được dịch theo **độ lệch ngày so với "Từ"** để ca làm qua nửa đêm
  /// (vd. 23:00 hôm nay → 01:30 hôm sau) vẫn giữ đúng quan hệ qua đêm.
  ///
  /// Picker không tự cập nhật khi `initialValue` đổi nên phải đẩy giá trị qua
  /// `pickerKey.setValue()` (gọi `didChange` cho cả field ngoài/lồng kèm
  /// `setState` để TextField chắc chắn rebuild).
  void _onDateRegisterChanged(DateTime? date) {
    if (date == null) return;

    final dayStart = DateTime(date.year, date.month, date.day);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      // Gom giá trị mới trước rồi mới ghi — tránh đọc field sau khi đã ghi ở
      // phiếu trước (mỗi lần ghi kích hoạt rebuild).
      final shifted = <String, (DateTime, DateTime?)>{};
      for (final key in _slipKeys) {
        final ts = _getSlipTimeStart(key);
        final te = _formKey.currentState
            ?.fields['ot_slip_${key}_time_end']
            ?.value as DateTime?;

        final newStart = ts == null
            ? _defaultStartOn(dayStart)
            : DateTime(
                dayStart.year,
                dayStart.month,
                dayStart.day,
                ts.hour,
                ts.minute,
              );

        // Độ lệch ngày của "Đến" so với "Từ" (0 = cùng ngày, 1 = qua đêm).
        final dayOffset =
            (ts == null || te == null) ? 0 : _dayDiff(te, ts);
        final newEnd = te == null
            ? null
            : DateTime(
                newStart.year,
                newStart.month,
                newStart.day + dayOffset,
                te.hour,
                te.minute,
              );
        shifted[key] = (newStart, newEnd);
      }

      for (final entry in shifted.entries) {
        _timeStartPickerKey(entry.key).currentState?.setValue(entry.value.$1);
        _timeEndPickerKey(entry.key).currentState?.setValue(entry.value.$2);
      }

      if (mounted) setState(() {});
    });
  }

  /// Số ngày lệch giữa hai mốc thời gian (`to` so với `from`).
  int _dayDiff(DateTime to, DateTime from) {
    final a = DateTime(to.year, to.month, to.day);
    final b = DateTime(from.year, from.month, from.day);
    return a.difference(b).inDays;
  }

  // ── Tab helpers ───────────────────────────────────────────────────────
  void _addSlip() {
    setState(() {
      final key =
          'k_${DateTime.now().microsecondsSinceEpoch}_${_slipKeys.length}';
      _slipKeys.add(key);
      // Phiếu mới dùng giờ bắt đầu mặc định trên ngày đăng ký hiện tại.
      _slipDefaultStarts[key] = _defaultStartOn(_getDateRegister());
      _selectedSlipIndex = _slipKeys.length - 1;
    });
  }

  void _removeSlipAt(int index) {
    if (_slipKeys.length <= 1 || index < 0 || index >= _slipKeys.length) {
      return;
    }
    setState(() {
      final removedKey = _slipKeys.removeAt(index);
      _slipDefaultStarts.remove(removedKey);
      if (_selectedSlipIndex >= _slipKeys.length) {
        _selectedSlipIndex = _slipKeys.length - 1;
      } else if (index < _selectedSlipIndex) {
        _selectedSlipIndex -= 1;
      }
    });
  }

  void _selectSlip(int index) {
    if (index < 0 || index >= _slipKeys.length) return;
    setState(() => _selectedSlipIndex = index);
  }

  String _slipTabLabel(int index) {
    if (index < 0 || index >= _slipKeys.length) return '—';
    final key = _slipKeys[index];
    final v = _formKey.currentState?.fields['ot_slip_${key}_time_start']?.value;
    if (v is DateTime) return DateFormat('dd/MM/yyyy').format(v);
    return DateFormat('dd/MM/yyyy').format(_getDateRegister());
  }

  // ── Hours calculation ─────────────────────────────────────────────────
  double? _computeSlipHours(String slipKey) {
    final form = _formKey.currentState;
    if (form == null) return null;
    final start =
        form.fields['ot_slip_${slipKey}_time_start']?.value as DateTime?;
    final end =
        form.fields['ot_slip_${slipKey}_time_end']?.value as DateTime?;
    if (start == null || end == null) return null;
    final diff = end.difference(start);
    if (diff.isNegative) return null;
    return diff.inMinutes / 60.0;
  }

  double _computeTotalHours() {
    double total = 0;
    for (final key in _slipKeys) {
      final h = _computeSlipHours(key);
      if (h != null && h > 0) total += h;
    }
    return total;
  }

  DateTime? _getSlipTimeStart(String slipKey) =>
      _formKey.currentState?.fields['ot_slip_${slipKey}_time_start']?.value
          as DateTime?;

  /// ID dự án đang chọn của một phiếu (null nếu chưa chọn).
  int? _getSlipProjectId(String slipKey) {
    final raw =
        _formKey.currentState?.fields['ot_slip_${slipKey}_project_id']?.value;
    final id = int.tryParse('${raw ?? ''}');
    return (id == null || id <= 0) ? null : id;
  }

  // ── Reactive callbacks ────────────────────────────────────────────────

  /// Khi ô "Từ" thay đổi — chỉ rebuild để cập nhật firstDate của ô "Đến".
  void _onSlipTimeStartChanged(String slipKey, DateTime? value) {
    setState(() {});
  }

  /// Khi ô "Đến" thay đổi:
  /// - Nếu ≤ "Từ" → xoá và báo lỗi.
  /// - Nếu > 20:00 → auto-tick phụ cấp ăn tối.
  void _onSlipEndTimeChanged(String slipKey, DateTime? value) {
    if (value == null) {
      setState(() {});
      return;
    }

    final ts = _getSlipTimeStart(slipKey);

    // Kiểm tra endTime phải sau startTime
    if (ts != null && !value.isAfter(ts)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _formKey.currentState
            ?.fields['ot_slip_${slipKey}_time_end']
            ?.didChange(null);
        context.showMessage(
          'Thời gian kết thúc phải sau thời gian bắt đầu',
          type: SnackBarType.error,
        );
      });
      setState(() {});
      return;
    }

    // >= 20:00 → auto-tick; < 20:00 → auto-untick
    final isAt20OrAfter = value.hour >= 20;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final field =
          _formKey.currentState?.fields['ot_slip_${slipKey}_overnight'];
      final current = field?.value as bool? ?? false;
      if (isAt20OrAfter && !current) field?.didChange(true);
      if (!isAt20OrAfter && current) field?.didChange(false);
    });

    setState(() {});
  }

  /// Khi user bật checkbox "Phụ cấp ăn tối" thủ công:
  /// nếu "Đến" < 20:00 → revert + báo lỗi.
  void _onSlipOvernightChanged(String slipKey, bool? value) {
    if (value != true) return;
    final te = _formKey.currentState
        ?.fields['ot_slip_${slipKey}_time_end']
        ?.value as DateTime?;
    if (te == null) return;
    if (te.hour < 20) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _formKey.currentState
            ?.fields['ot_slip_${slipKey}_overnight']
            ?.didChange(false);
        context.showMessage(
          'Phụ cấp ăn tối chỉ hỗ trợ từ 20:00',
          type: SnackBarType.error,
        );
      });
    }
  }

  // ── Collect slip rows for validate ────────────────────────────────────
  List<OvertimeAddSlipRow> _collectSlipRows(Map<String, dynamic> values) {
    return [
      for (final key in _slipKeys)
        (
          timeStart:
              values['ot_slip_${key}_time_start'] as DateTime?,
          endTime: values['ot_slip_${key}_time_end'] as DateTime?,
          typeId:
              int.tryParse('${values['ot_slip_${key}_type_id'] ?? ''}') ?? 0,
          location: int.tryParse(
                  '${values['ot_slip_${key}_location_id'] ?? ''}') ??
              0,
          projectId:
              int.tryParse('${values['ot_slip_${key}_project_id'] ?? ''}'),
          projectItemId: int.tryParse(
              '${values['ot_slip_${key}_project_item_id'] ?? ''}'),
          overnight: (values['ot_slip_${key}_overnight'] as bool?) ?? false,
          reason: '${values['ot_slip_${key}_reason'] ?? ''}'.trim(),
        ),
    ];
  }

  bool _getIsProblem() {
    final v =
        _formKey.currentState?.fields['ot_is_problem']?.value as bool?;
    return v ?? false;
  }

  List<PlatformFile> _getAttachedFiles() {
    final v = _formKey.currentState?.fields['ot_attachment']?.value;
    if (v is List<PlatformFile>) return v;
    return [];
  }

  // ── Bottom sheets ─────────────────────────────────────────────────────
  Future<void> _openApproverSheet() async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;

    final items =
        bloc.state.approvers.where((e) => e.isDeleted != true).toList();
    if (items.isEmpty) {
      context.showMessage('Chưa có người kiểm duyệt',
          type: SnackBarType.error);
      return;
    }

    await openSelectBottomSheet<ApproverItem>(
      context: context,
      title: 'Chọn người duyệt',
      items: items,
      displayText: (a) => '${a.code ?? ''} - ${a.fullName ?? ''}'.trim(),
      onSelected: (item) {
        final idValue = approvedOvertimePayloadValue(item);
        final line = '${item.code ?? ''} - ${item.fullName ?? ''}'.trim();
        form.fields['ot_approver_id']?.didChange(idValue.toString());
        form.fields['ot_approver_text']?.didChange(line);
        setState(() {});
      },
    );
  }

  Future<void> _openTypeSheet(String slipKey) async {
    final form = _formKey.currentState;
    if (form == null) return;

    final items = bloc.state.overtimeTypes
        .where((e) => e.isDeleted != true)
        .toList();
    if (items.isEmpty) {
      context.showMessage('Chưa có loại làm thêm', type: SnackBarType.error);
      return;
    }

    await openSelectBottomSheet<OvertimeType>(
      context: context,
      title: 'Chọn loại làm thêm',
      items: items,
      displayText: (o) => o.type ?? '',
      onSelected: (o) {
        form.fields['ot_slip_${slipKey}_type_id']
            ?.didChange(o.id.toString());
        form.fields['ot_slip_${slipKey}_type_text']?.didChange(o.type ?? '');
        setState(() {});
      },
    );
  }

  Future<void> _openProjectSheet(String slipKey) async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;

    await openSelectBottomSheet<OvertimeProject>(
      context: context,
      title: 'Chọn dự án',
      itemsStream: projectItemsStream(
        bloc,
        selectItems: (state) =>
            state.overtimeProjects.where((e) => e.isDeleted != true).toList(),
        // Bloc gán danh sách dự án cùng lúc với status success.
        isLoaded: (state) => state.status == BaseStateStatus.success,
      ),
      displayText: (p) =>
          '${p.projectCode ?? ''} - ${p.projectName ?? ''}'.trim(),
      onSelected: (p) {
        // Đổi dự án → xoá hạng mục cũ (không còn thuộc dự án mới).
        form.fields['ot_slip_${slipKey}_project_item_id']?.didChange('');
        form.fields['ot_slip_${slipKey}_project_item_text']?.didChange('');

        form.fields['ot_slip_${slipKey}_project_id']
            ?.didChange(p.id.toString());
        form.fields['ot_slip_${slipKey}_project_text']
            ?.didChange(p.projectName ?? '');

        // Tải hạng mục công việc của dự án vừa chọn.
        bloc.add(OvertimeEvent.loadProjectItems(projectId: p.id));
        setState(() {});
      },
    );
  }

  /// Mở sheet chọn hạng mục công việc của dự án đang chọn.
  ///
  /// Hạng mục được tải theo `projectId` khi người dùng chọn dự án; nếu chưa có
  /// trong cache thì gọi API ngay.
  Future<void> _openProjectItemSheet(String slipKey) async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;

    final projectId =
        int.tryParse('${form.fields['ot_slip_${slipKey}_project_id']?.value ?? ''}');
    if (projectId == null || projectId <= 0) {
      context.showMessage('Vui lòng chọn dự án trước',
          type: SnackBarType.error);
      return;
    }

    final items = await bloc.loadProjectItems(projectId);
    if (!mounted) return;

    if (items.isEmpty) {
      context.showMessage('Dự án chưa có hạng mục công việc',
          type: SnackBarType.error);
      return;
    }

    await openSelectBottomSheet<OvertimeProjectItem>(
      context: context,
      title: 'Chọn hạng mục công việc',
      items: items,
      displayText: (i) => '${i.code ?? ''} - ${i.mission ?? ''}'.trim(),
      onSelected: (i) {
        form.fields['ot_slip_${slipKey}_project_item_id']
            ?.didChange(i.id.toString());
        form.fields['ot_slip_${slipKey}_project_item_text']
            ?.didChange(i.mission ?? '');
        setState(() {});
      },
    );
  }

  // ── Submit ────────────────────────────────────────────────────────────
  void _onSubmit(OvertimeState state) {
    FocusScope.of(context).unfocus();

    final formState = _formKey.currentState;
    if (formState == null) return;
    
    // Validate form first
    if (!formState.validate()) {
      if (!_autoValidate) setState(() => _autoValidate = true);

      FormHelper.focusFirstError(
        formState: formState,
        slipPrefix: '_slip_',
        slipKeys: _slipKeys,
        onSlipError: (idx) => setState(() => _selectedSlipIndex = idx),
      );

      if (_slipKeys.length >= 2) {
        context.showMessage(
          'Vui lòng điền đầy đủ thông tin các phiếu',
          type: SnackBarType.error,
        );
      }
      return;
    }
    
    formState.save();

    final values = formState.value;
    final isProblem = (values['ot_is_problem'] as bool?) ?? false;
    final attachedFiles = _getAttachedFiles();

    final err = ValidateHelper.validateOvertimeAddSubmit(
      approverIdRaw: '${values['ot_approver_id'] ?? ''}',
      dateRegister: values['ot_date_register'] as DateTime?,
      isProblem: isProblem,
      slips: _collectSlipRows(values),
      hasAttachment: attachedFiles.isNotEmpty,
      departmentId: null,
      isProjectItemRequired: state.isProjectItemRequired,
    );
    if (err != null) {
      context.showMessage(err, type: SnackBarType.error);
      return;
    }

    final approvedId =
        int.tryParse('${values['ot_approver_id'] ?? ''}'.trim()) ?? 0;
    final dateRegister = values['ot_date_register'] as DateTime;

    final slips = <OvertimeAddSlip>[];
    for (final key in _slipKeys) {
      final ts = values['ot_slip_${key}_time_start'] as DateTime;
      final te = values['ot_slip_${key}_time_end'] as DateTime;
      final typeId =
          int.tryParse('${values['ot_slip_${key}_type_id'] ?? ''}') ?? 0;
      final location =
          int.tryParse('${values['ot_slip_${key}_location_id'] ?? ''}') ?? 0;
      final projectId =
          int.tryParse('${values['ot_slip_${key}_project_id'] ?? ''}');
      final projectItemId = int.tryParse(
          '${values['ot_slip_${key}_project_item_id'] ?? ''}');
      final overnight =
          (values['ot_slip_${key}_overnight'] as bool?) ?? false;
      final reason =
          '${values['ot_slip_${key}_reason'] ?? ''}'.trim();

      slips.add(OvertimeAddSlip(
        timeStart: ts,
        endTime: te,
        typeId: typeId,
        location: location,
        overnight: overnight,
        reason: reason,
        projectId: projectId,
        projectItemId: projectItemId,
      ));
    }

    Map<String, String?>? fileInfo;
    if (attachedFiles.isNotEmpty) {
      final f = attachedFiles.first;
      fileInfo = {'fileName': f.name, 'originPath': f.path};
    }

    bloc.add(OvertimeEvent.submitBatch(
      approvedId: approvedId,
      dateRegister: dateRegister,
      isProblem: isProblem,
      slips: slips,
      fileInfo: fileInfo,
    ));
  }

  // ── UI ────────────────────────────────────────────────────────────────
  @override
  Widget renderUI(BuildContext context) {
    return Stack(
      children: [
        MultiBlocListener(
          listeners: [
            BlocListener<OvertimeBloc, OvertimeState>(
              listenWhen: (p, c) =>
                  p.submitSuccess != c.submitSuccess ||
                  p.message != c.message ||
                  p.status != c.status,
              listener: (context, state) {
                if (state.status == BaseStateStatus.failed &&
                    (state.message ?? '').isNotEmpty &&
                    !state.isSubmitting) {
                  context.showMessage(state.message!, type: SnackBarType.error);
                }
                if ((state.message ?? '').isNotEmpty && state.submitSuccess) {
                  context.showMessage(state.message!, type: SnackBarType.success);
                }
                if (state.submitSuccess) {
                  bloc.add(const OvertimeEvent.clearSubmitState());
                  context.pop(true);
                }
              },
            ),
            BlocListener<OvertimeBloc, OvertimeState>(
              listenWhen: (previous, current) =>
                  previous.approveId != current.approveId ||
                  previous.approvers != current.approvers,
              listener: (context, state) {
                if (state.approveId != null && state.approvers.isNotEmpty) {
                  final form = _formKey.currentState;
                  if (form == null) return;

                  final targetId = state.approveId!.approveId;
                  final match = state.approvers.cast<ApproverItem?>().firstWhere(
                    (a) {
                      if (a == null || a.isDeleted == true) return false;
                      return approvedOvertimePayloadValue(a) == targetId;
                    },
                    orElse: () => null,
                  );

                  if (match != null) {
                    final idValue = approvedOvertimePayloadValue(match);
                    final line =
                        '${match.code ?? ''} - ${match.fullName ?? ''}'.trim();
                    form.fields['ot_approver_id']?.didChange(idValue.toString());
                    form.fields['ot_approver_text']?.didChange(line);
                    setState(() {});
                  }
                }
              },
            ),
          ],
          child: BaseScaffold(
            appBar: AppBarCommon(
              title: const Text('Tạo đơn làm thêm giờ'),
              onBackTap: () => context.pop(),
            ),
            body: Padding(
              padding: const EdgeInsets.all(12),
              child: BlocBuilder<OvertimeBloc, OvertimeState>(
                builder: (context, state) {
                  return FormBuilder(
                    key: _formKey,
                    autovalidateMode: _autoValidate
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    onChanged: () => setState(() {}),
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                // ── Card 1: Thông tin tăng ca ──────────
                                FormCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 4),

                                      // Ngày đăng ký
                                      FormDateTimePicker(
                                        nameForm: 'ot_date_register',
                                        nameTimePicker:
                                            'ot_date_register_inner',
                                        label: 'Ngày đăng ký',
                                        icon: Icons.date_range_outlined,
                                        inputType: InputType.date,
                                        format: DateFormat('dd/MM/yyyy'),
                                        initialValue: _todayStart,
                                        initialDate: _todayStart,
                                        firstDate: _yesterdayStart,
                                        lastDate: _todayStart,
                                        selectableDayPredicate: _isYesterdayOrToday,
                                        autovalidateMode: _autoValidate
                                            ? AutovalidateMode.onUserInteraction
                                            : AutovalidateMode.disabled,
                                        isRequired: true,
                                        onChanged: _onDateRegisterChanged,
                                        validator: (v) {
                                          if (v == null) return 'Vui lòng chọn ngày đăng ký';
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 12),

                                      // Người duyệt
                                      FormBuilderField<String>(
                                        name: 'ot_approver_id',
                                        initialValue: '',
                                        autovalidateMode: _autoValidate
                                            ? AutovalidateMode.onUserInteraction
                                            : AutovalidateMode.disabled,
                                        builder: (_) =>
                                            const SizedBox.shrink(),
                                      ),
                                      FormInputField(
                                        readOnly: true,
                                        nameForm: 'ot_approver_text',
                                        nameTextField: 'ot_approver_text_tf',
                                        label: 'Người duyệt',
                                        icon: Icons.person_outlined,
                                        initialValue: '',
                                        autovalidateMode: _autoValidate
                                            ? AutovalidateMode.onUserInteraction
                                            : AutovalidateMode.disabled,
                                        isRequired: true,
                                        onTap: state.status == BaseStateStatus.loading ? null : _openApproverSheet,
                                        validator: (v) {
                                          if (v == null || v.isEmpty) return 'Vui lòng chọn người duyệt';
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 8),

                                      // Checkbox bổ sung
                                      FormCheckbox(
                                        name: 'ot_is_problem',
                                        title: const Text(
                                          'Đăng ký bổ sung',
                                          style: TextStyle(fontSize: 14),
                                        ),
                                        onChanged: (value) {
                                          if (value == true &&
                                              !state
                                                  .isSupplementaryRegistrationOpen) {
                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                              if (!mounted) return;
                                              _formKey.currentState?.fields[
                                                      'ot_is_problem']
                                                  ?.didChange(false);
                                            });
                                            context.showMessage(
                                              'Nhân sự chưa mở đăng ký bổ sung',
                                              type: SnackBarType.error,
                                            );
                                            return;
                                          }
                                          setState(() {});
                                        },
                                      ),

                                      // File đính kèm
                                      FormFilePicker(
                                        name: 'ot_attachment',
                                        label: 'File đính kèm'
                                            '${_getIsProblem() ? ' (bắt buộc)' : ''}',
                                        icon: Icons.attach_file_outlined,
                                        allowMultiple: true,
                                        onChanged: (_) => setState(() {}),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),

                                // ── Card 2: Thông tin công việc ────────
                                FormCard(
                                  title: 'Thông tin đăng ký',
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 4),

                                      // Tổng số giờ OT
                                      _TotalHoursRow(
                                        totalHours: _computeTotalHours(),
                                      ),
                                      const SizedBox(height: 8),

                                      _OvertimeSlipTabsBar(
                                        labels: List.generate(
                                          _slipKeys.length,
                                          _slipTabLabel,
                                        ),
                                        selectedIndex: _safeSlipIndex,
                                        onSelect: _selectSlip,
                                        onRemoveAt: _removeSlipAt,
                                        onAdd: _addSlip,
                                      ),
                                      const SizedBox(height: 12),
                                      IndexedStack(
                                        index: _safeSlipIndex,
                                        sizing: StackFit.loose,
                                        children: [
                                          for (final key in _slipKeys)
                                            OvertimeSlipFormFields(
                                              slipKey: key,
                                              dateRegister: _getDateRegister(),
                                              onTypeTap: _openTypeSheet,
                                              onProjectTap: _openProjectSheet,
                                              onProjectItemTap:
                                                  _openProjectItemSheet,
                                              computedHours:
                                                  _computeSlipHours(key),
                                              initialTimeStart:
                                                  _defaultSlipTimeStart(key),
                                              onTimeStartChanged:
                                                  _onSlipTimeStartChanged,
                                              onEndTimeChanged:
                                                  _onSlipEndTimeChanged,
                                              onOvernightChanged:
                                                  _onSlipOvernightChanged,
                                              isProjectRequired:
                                                  state.isProjectRequired,
                                              isProjectItemRequired:
                                                  state.isProjectItemRequired,
                                              hasProjectSelected:
                                                  _getSlipProjectId(key) != null,
                                              timeStartPickerKey:
                                                  _timeStartPickerKey(key),
                                              timeEndPickerKey:
                                                  _timeEndPickerKey(key),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                              ],
                            ),
                          ),
                        ),
                        FormActions(
                          mode: FormActionMode.add,
                          submitEnabled: true,
                          onSubmit: () => _onSubmit(state),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        // Loading overlay
        BlocBuilder<OvertimeBloc, OvertimeState>(
          buildWhen: (p, c) => p.isSubmitting != c.isSubmitting,
          builder: (context, state) {
            if (!state.isSubmitting) return const SizedBox.shrink();
            return Positioned.fill(
              child: AbsorbPointer(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.45),
                  alignment: Alignment.center,
                  child: Lottie.asset(
                    'assets/lotties/Loading.json',
                    width: 240,
                    height: 240,
                    repeat: true,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Hiển thị tổng số giờ OT.
class _TotalHoursRow extends StatelessWidget {
  const _TotalHoursRow({required this.totalHours});

  final double totalHours;

  @override
  Widget build(BuildContext context) {
    final _s = totalHours.toStringAsFixed(2).replaceAll(RegExp(r'0+$'), '');
    final text = _s.endsWith('.') ? _s.substring(0, _s.length - 1) : _s;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryERP.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryERP.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time_rounded,
              size: 16, color: AppColors.primaryERP),
          const SizedBox(width: 6),
          Text(
            'Tổng số giờ OT: ',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.primaryERP,
            ),
          ),
          Text(
            '$text giờ',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryERP,
            ),
          ),
        ],
      ),
    );
  }
}

/// Tab bar nội bộ.
class _OvertimeSlipTabsBar extends StatelessWidget {
  const _OvertimeSlipTabsBar({
    required this.labels,
    required this.selectedIndex,
    required this.onSelect,
    required this.onRemoveAt,
    required this.onAdd,
  });

  final List<String> labels;
  final int selectedIndex;
  final void Function(int) onSelect;
  final void Function(int) onRemoveAt;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => onSelect(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: i == selectedIndex
                        ? AppColors.primaryERP.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: i == selectedIndex
                          ? AppColors.primaryERP
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        labels[i],
                        style: TextStyle(
                          fontSize: 13,
                          color: i == selectedIndex
                              ? AppColors.primaryERP
                              : Colors.black87,
                          fontWeight: i == selectedIndex
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                      if (labels.length > 1) ...[
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => onRemoveAt(i),
                          child: const Icon(
                            Icons.close,
                            size: 15,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add_circle_outline),
            color: AppColors.primaryERP,
          ),
        ],
      ),
    );
  }
}
