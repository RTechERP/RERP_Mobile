import 'dart:async';

import 'package:intl/intl.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../di/injection.dart';
import '../../../features/workplace/app/reg_work/view/pages/salary/view/bloc/salary_bloc.dart';

import '../../../features/workplace/app/reg_work/view/pages/work_trip/data/datasource/models/work_trip_model.dart';
import '../../../features/workplace/app/reg_work/view/pages/work_trip/view/widgets/work_trip_add_constants.dart';
import '../../../features/workplace/app/reg_work/view/pages/work_trip/view/widgets/work_trip_vehicle_dialog.dart';
import '../../../features/workplace/app/reports/view/tech/view/bloc/tech_bloc.dart';
import '../../../features/workplace/app/reports/view/tech/view/widgets/tech_hours_rule_content.dart';
import '../../../routes/route_names.dart';
import '../../app_theme/index.dart';
import '../../common_ui.dart';
import '../../constants/index.dart';
import '../../services/custom_toast.dart';
import '../../services/update/force_update_service.dart';

import '../../widgets/form/index.dart';
import '../navigation/navigation_utils.dart';
import 'base_dialog/base_dialog.dart';
import '../../../features/workplace/app/reg_general/view/pages/work_category/view/widgets/work_problem_dialog.dart';
import '../../../features/workplace/app/reg_work/view/pages/salary/pincode/pincode.dart';

class DialogService {
  static DateTime? _lastToastTime;
  static const int _toastCooldownSeconds = 3;
  static const int _maxPinRetry = 3;
  static int _pinFailedCount = 0;
  static bool _isPinDialogShown = false;

  static void resetPinFailedCount() {
    _pinFailedCount = 0;
  }

  static Future<bool?> showPinDialog({
    required BuildContext context,
    bool isLoading = false,
    String? errorMessage,
  }) async {
    if (_isPinDialogShown) return null;
    _isPinDialogShown = true;

    bool? confirmed;
    bool _waitingScreenResult = false;
    final Completer<bool?> _screenResultCompleter = Completer<bool?>();

    final controller = PinInputController();
    int currentRetryCount = _pinFailedCount;
    bool isLocked = _pinFailedCount >= _maxPinRetry;

    await showDialog<bool?>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return BlocProvider(
          create: (_) => getIt<SalaryBloc>(),
          child: BlocConsumer<SalaryBloc, SalaryState>(
            listenWhen: (prev, curr) =>
                prev.pinVerified != curr.pinVerified ||
                prev.pinError != curr.pinError ||
                prev.isVerifyingPin != curr.isVerifyingPin,
            listener: (blocContext, state) {
              if (state.pinVerified) {
                confirmed = true;
                _pinFailedCount = 0;
                Navigator.of(dialogContext).pop(true);
                return;
              }
              if (state.pinError != null && !state.isVerifyingPin) {
                currentRetryCount = _pinFailedCount + 1;
                _pinFailedCount = currentRetryCount;
                isLocked = _pinFailedCount >= _maxPinRetry;
                controller.setError();
              }
            },
            builder: (blocContext, state) {
              return PinDialogWidget(
                controller: controller,
                state: state,
                pinRetryCount: currentRetryCount,
                isPinLocked: isLocked,
                onSubmit: (pin) {
                  if (isLocked) return;
                  blocContext.read<SalaryBloc>().add(
                    SalaryEvent.verifyPin(pin),
                  );
                },
                onCancel: () {
                  _pinFailedCount = 0;
                  confirmed = false;
                  Navigator.of(dialogContext).pop(false);
                  context.pop();
                },
                onForgotPin: () {
                  _pinFailedCount = 0;
                  confirmed = null;
                  _waitingScreenResult = true;
                  Navigator.of(dialogContext).pop(null);
                  context.push<bool>(RouteNames.salaryForgotPin).then((result) {
                    confirmed = result == true ? true : false;
                    _isPinDialogShown = false;
                    _waitingScreenResult = false;
                    if (!_screenResultCompleter.isCompleted) {
                      _screenResultCompleter.complete(confirmed);
                    }
                  });
                },
              );
            },
          ),
        );
      },
    );

    if (_waitingScreenResult) {
      return _screenResultCompleter.future;
    }

    _isPinDialogShown = false;
    return confirmed;
  }

  /// Toast error
  static void showToastFailed({
    required BuildContext context,
    String? mess,
    PositionedToastBuilder? positionedToastBuilder,
  }) {
    if (!context.mounted) return;

    final now = DateTime.now();
    if (_lastToastTime != null &&
        now.difference(_lastToastTime!).inSeconds < _toastCooldownSeconds) {
      return;
    }

    _lastToastTime = now;

    CustomToast.showToastWithoutAppIcon(
      context: context,
      toastDuration: const Duration(seconds: _toastCooldownSeconds),
      positionedToastBuilder: positionedToastBuilder,
      message: mess ?? 'dialog_service.an_error_occurred_please_try_again'.tr(),
    );
  }

  /// Dialog processing / developing
  static Future<void> showProcessing({required BuildContext context}) {
    return BaseDialog.oneOptionDialog(
      context: context,
      title: 'common.notification'.tr(),
      description: 'common.process'.tr(),
      onTapFunc: () {
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
  }

  /// Dialog thông báo thiết bị hiện tại không phải PDA nên không thao tác
  /// được chức năng quét bằng phần cứng.
  static Future<void> showPdaDeviceRequired({required BuildContext context}) {
    return BaseDialog.oneOptionDialog(
      context: context,
      image: const Icon(Icons.qr_code_scanner, size: 56, color: AppColors.main),
      title: 'Thiết bị không hỗ trợ',
      description: 'Vui lòng sử dụng thiết bị PDA để thao tác',
      contentButton: 'Đã hiểu',
      onTapFunc: () {
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
  }

  /// Dialog bắt buộc cập nhật phiên bản mới.
  /// - Cập nhật ngay: mở store.
  /// - Huỷ: thoát app.
  static Future<void> showForceUpdate({required BuildContext context}) {
    return BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(Icons.system_update, size: 64, color: AppColors.main),
      title: 'Cập nhật phiên bản mới',
      description: 'Vui lòng cập nhật phiên bản mới để tiếp tục sử dụng.',
      contentTopButton: 'Cập nhật',
      topButtonFunc: () {
        Navigator.of(context, rootNavigator: true).pop();
        ForceUpdateService.openStoreAndExit();
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        Navigator.of(context, rootNavigator: true).pop();
        ForceUpdateService.exitApp();
      },
    );
  }

  /// Dialog hiển thị nội dung cập nhật sau khi app đã được update.
  /// [content] là field `Content` lấy từ API version.
  static Future<void> showUpdateContent({
    required BuildContext context,
    required String content,
  }) {
    return BaseDialog.oneOptionDialog(
      context: context,
      contentWidget: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon xác nhận cập nhật thành công (check xanh), tránh gây hiểu nhầm
          // là app đang cần cập nhật.
          Center(
            child: Container(
              width: 68.w,
              height: 68.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.stateSuccessColor.withValues(alpha: 0.12),
              ),
              child: Icon(
                Icons.check_rounded,
                size: 38.sp,
                color: AppColors.stateSuccessColor,
              ),
            ),
          ),
          SizedBox(height: AppUICommons.mediumVerticalSpacing),
          Center(
            child: Text(
              'Cập nhật thành công',
              textAlign: TextAlign.center,
              style: AppStyles.headingTitle6.copyWith(
                color: AppColors.textSuccessColor,
              ),
            ),
          ),
          SizedBox(height: AppUICommons.mediumVerticalSpacing),

          // Tiêu đề nhỏ cho phần nội dung.
          Row(
            children: [
              Container(
                width: 3.w,
                height: 14.h,
                decoration: BoxDecoration(
                  color: AppColors.main,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(width: AppUICommons.smallHorizontalSpacing),
              Text(
                'Nội dung cập nhật',
                style: AppStyles.subtitle3.copyWith(
                  color: AppColors.textSuccessColor,
                ),
              ),
            ],
          ),
          SizedBox(height: AppUICommons.smallVerticalSpacing),

          // Khung nội dung: ôm theo text, scroll khi nội dung vượt quá giới hạn.
          Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.4,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppUICommons.smallHorizontalPadding,
              vertical: AppUICommons.smallVerticalPadding,
            ),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Scrollbar(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  textAlign: TextAlign.left,
                  style: AppStyles.body2.copyWith(
                    color: AppColors.textSecondaryColor,
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: AppUICommons.smallVerticalSpacing),
        ],
      ),
      contentButton: 'Đã hiểu',
      onTapFunc: () {
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
  }

  static Future<void> showOverall({
    required BuildContext context,
    required contentWidget,
  }) {
    return BaseDialog.baseDialog(
      context: context,
      haveCancelBottomBtn: false,
      contentWidget: contentWidget,
      barrierDismissible: true,
    );
  }

  static Future<T?> showFullscreen<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color barrierColor = const Color(0x99000000),
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: barrierColor,
      pageBuilder: (_, __, ___) => child,
      transitionBuilder: (context, animation, secondaryAnimation, dialogChild) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: dialogChild,
          ),
        );
      },
    );
  }

  static Future<String?> showProblemDialog({
    required BuildContext context,
    String? initialProblems,
    List<dynamic> problems = const [],
    void Function(String content)? onSave,
  }) async {
    return showDialog<String>(
      context: context,
      builder: (_) => WorkProblemDialog(
        problems: problems,
        initialProblems: initialProblems,
        onSave: onSave,
      ),
    );
  }

  static Future<void> showMailReport({
    required BuildContext context,
    required TechState state,
    required DateTime dateReport,
    required Future<void> Function() onSubmit,
    required Future<void> Function() onSendMail,
    VoidCallback? onConfirm,
    bool isEdit = false,
  }) async {
    final confirmed = await BaseDialog.twoOptionVerticalDialog(
      context: context,
      title: 'Xem trước nội dung báo cáo',
      descriptionWidget: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: buildMailPreview(context, state, dateReport),
      ),
      image: Image.asset(AppImages.logo_login, width: 30, height: 30),
      contentTopButton: 'Lưu báo cáo',
      contentBottomButton: 'Hủy',
      topButtonFunc: () => context.pop(true),
      bottomButtonFunc: () => context.pop(false),
    );

    if (confirmed != true) return;

    await _runFlow(
      context: context,
      dateReport: dateReport,
      onSubmit: onSubmit,
      onSendMail: onSendMail,
      onConfirm: onConfirm,
      isEdit: isEdit,
    );
  }

  static Future<void> _runFlow({
    required BuildContext context,
    required DateTime dateReport,
    required Future<void> Function() onSubmit,
    required Future<void> Function() onSendMail,
    VoidCallback? onConfirm,
    required bool isEdit,
  }) async {
    final bloc = context.read<TechBloc>();

    try {
      bloc.add(const TechEvent.resetSubmitFlags());

      await onSubmit();

      await _waitUntil(
        bloc,
        (s) => s.submitSuccess == true || s.saveSuccess == true,
      );

      if (!context.mounted) return;

      await onSendMail();

      await _waitUntil(bloc, (s) => s.sendMailSuccess == true);

      if (!context.mounted) return;

      final latestState = bloc.state;
      final text = buildMailPreviewText(latestState, dateReport);

      await Clipboard.setData(ClipboardData(text: text));

      await Future.delayed(const Duration(milliseconds: 150));

      final box = context.findRenderObject() as RenderBox?;
      if (box != null) {
        await SharePlus.instance.share(
          ShareParams(
            subject: 'Báo cáo công việc',
            text: text,
            sharePositionOrigin: Rect.fromLTWH(
              0,
              0,
              MediaQuery.of(context).size.width,
              MediaQuery.of(context).size.height / 2,
            ),
          ),
        );
      }

      if (!context.mounted) return;

      context.pop(true);

      onConfirm?.call();
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> _waitUntil(
    TechBloc bloc,
    bool Function(TechState) predicate, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    await bloc.stream.firstWhere(predicate).timeout(timeout);
  }

  /// Chờ sendMailSuccess = true từ bloc.
  static Future<void> waitUntilMailSuccess(TechBloc bloc) async {
    await bloc.stream
        .firstWhere((s) => s.sendMailSuccess == true)
        .timeout(const Duration(seconds: 30));
  }

  static String buildMailPreviewText(TechState state, DateTime dateReport) {
    final b = StringBuffer();
    final projects = state.projects;

    String _clean(String? v) => (v ?? '').trim();

    void _writeSection(String title, List<String> lines) {
      b.writeln('\n* $title:');
      if (lines.isEmpty) {
        b.writeln('- Không có');
      } else {
        for (final l in lines) {
          b.writeln(l);
        }
      }
    }

    b.writeln(
      'Báo cáo công việc ngày ${DateFormat('dd/MM/yyyy').format(dateReport)}',
    );

    /// Mã dự án
    _writeSection(
      'Mã dự án - Tên dự án',
      projects
          .map((p) => '${_clean(p.projectCode)} - ${_clean(p.name)}')
          .where((e) => e.trim() != '-')
          .toList(),
    );

    /// Nội dung công việc
    final contents = <String>[];
    for (final p in projects) {
      for (final w in p.works) {
        final lines = _clean(
          w.content,
        ).split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty);
        if (lines.isNotEmpty) {
          contents.add('${w.code}:');
          contents.addAll(lines);
          contents.add('');
        }
      }
    }
    _writeSection('Nội dung công việc', contents);

    /// Kết quả công việc
    final results = <String>[];
    for (final p in projects) {
      for (final w in p.works) {
        final lines = _clean(
          w.results,
        ).split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty);
        if (lines.isNotEmpty) {
          results.add('${w.code}:');
          results.addAll(lines);
          results.add('');
        }
      }
    }
    _writeSection('Kết quả công việc', results);

    /// Tồn đọng
    final backlogs = <String>[];
    for (final p in projects) {
      for (final w in p.works) {
        final v = _clean(w.backlog);
        if (v.isNotEmpty) {
          backlogs.add('${w.code}: $v');
        }
      }
    }

    /// Tồn đọng
    _writeSection(
      'Tồn đọng',
      _clean(state.backlog).isNotEmpty ? [state.backlog!.trim()] : [],
    );

    /// Ghi chú
    _writeSection(
      'Ghi chú',
      _clean(state.note).isNotEmpty ? [state.note!.trim()] : [],
    );

    /// Vấn đề phát sinh
    _writeSection(
      'Vấn đề phát sinh',
      _clean(state.problem).isNotEmpty ? [state.problem!.trim()] : [],
    );

    /// Giải pháp
    _writeSection(
      'Giải pháp cho vấn đề phát sinh',
      _clean(state.problemSolve).isNotEmpty ? [state.problemSolve!.trim()] : [],
    );

    /// Kế hoạch ngày tiếp theo
    _writeSection(
      'Kế hoạch ngày tiếp theo',
      _clean(state.planNextDay).isNotEmpty ? [state.planNextDay!.trim()] : [],
    );

    return b.toString().trimRight();
  }

  static Widget buildMailPreview(
    BuildContext context,
    TechState state,
    DateTime dateReport,
  ) {
    final projects = state.projects;

    String _clean(String? v) => (v ?? '').trim();

    Widget _section(String title, List<Widget> children) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          _h('* $title:'),
          if (children.isEmpty) _p('- Không có') else ...children,
        ],
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _h(
            'Báo cáo công việc ngày ${DateFormat('dd/MM/yyyy').format(dateReport)}',
          ),
          const SizedBox(height: 8),

          /// Mã dự án
          _section(
            'Mã dự án - Tên dự án',
            projects
                .map((p) => '${_clean(p.projectCode)} - ${_clean(p.name)}')
                .where((e) => e.trim() != '-')
                .map((e) => _p(e))
                .toList(),
          ),

          /// Nội dung công việc
          _section(
            'Nội dung công việc',
            projects
                .expand((p) => p.works)
                .where((w) => _clean(w.content).isNotEmpty)
                .map(
                  (w) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [_b('${w.code}:'), _p(_clean(w.content))],
                  ),
                )
                .toList(),
          ),

          /// Kết quả công việc
          _section(
            'Kết quả công việc',
            projects
                .expand((p) => p.works)
                .where((w) => _clean(w.results).isNotEmpty)
                .map(
                  (w) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [_b('${w.code}:'), _p(_clean(w.results))],
                  ),
                )
                .toList(),
          ),

          /// Tồn đọng
          _section(
            'Tồn đọng',
            _clean(state.backlog).isNotEmpty ? [_p(_clean(state.backlog))] : [],
          ),

          /// Ghi chú
          _section(
            'Ghi chú',
            _clean(state.note).isNotEmpty ? [_p(_clean(state.note))] : [],
          ),

          /// Vấn đề phát sinh
          _section(
            'Vấn đề phát sinh',
            _clean(state.problem).isNotEmpty ? [_p(_clean(state.problem))] : [],
          ),

          /// Giải pháp
          _section(
            'Giải pháp cho vấn đề phát sinh',
            _clean(state.problemSolve).isNotEmpty
                ? [_p(_clean(state.problemSolve))]
                : [],
          ),

          /// Kế hoạch ngày tiếp theo
          _section(
            'Kế hoạch ngày tiếp theo',
            _clean(state.planNextDay).isNotEmpty
                ? [_p(_clean(state.planNextDay))]
                : [],
          ),
        ],
      ),
    );
  }

  static Widget _h(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  );

  static Widget _b(String text) => Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
  );

  static Widget _p(String text) => Padding(
    padding: const EdgeInsets.only(left: 8, bottom: 4),
    child: Text(text),
  );

  static Future<void> showCancelLunch({
    required BuildContext context,
    VoidCallback? onConfirm,
  }) {
    return BaseDialog.twoOptionVerticalDialog(
      context: context,
      description: 'Bạn có chắc chắn muốn huỷ?',

      /// 🖼 Icon / Image huỷ
      image: Image.asset(AppImages.logo_login, width: 40, height: 40),

      /// 🔴 Nút xác nhận huỷ
      topButtonFunc: () {
        onBack(context);
        onConfirm?.call();
      },

      /// ⚪ Nút thoát
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  static Future<void> showSelectHr({required BuildContext context}) {
    return BaseDialog.twoOptionHorizontalDialog(
      context: context,

      haveCancelBottomBtn: true,
      heading: 'Lựa chọn',
      contentLeftButton: 'Hành chính - IT',
      leftAssetPath: AppImages.report_hr_it,
      leftBgColor: AppColors.grey_bg,
      leftButtonFunc: () async {
        onBack(context); // đóng dialog trước
        return context.push(RouteNames.reportHRAdmin);
      },

      contentRightButton: 'Lái xe - Cắt phim',
      rightAssetPath: AppImages.report_hr_driver,
      rightBgColor: AppColors.grey_bg,
      rightButtonFunc: () async {
        onBack(context);
        return context.push(RouteNames.reportHRLXCP);
      },
    );
  }

  static Future<void> showSelectSale({required BuildContext context}) {
    return BaseDialog.twoOptionHorizontalDialog(
      context: context,

      haveCancelBottomBtn: true,
      heading: 'Lựa chọn',
      contentLeftButton: 'Sale Admin',
      leftAssetPath: AppImages.report_sale_admin,
      leftBgColor: AppColors.grey_bg,
      leftButtonFunc: () async {
        onBack(context); // đóng dialog trước
        // return context.push(RouteNames.reportSaleAdmin);
        return null;
      },

      contentRightButton: 'Nhân viên sale',
      rightAssetPath: AppImages.report_saler,
      rightBgColor: AppColors.grey_bg,
      rightButtonFunc: () async {
        onBack(context);
        // return context.push(RouteNames.reportSaleStaff);
        return null;
      },
    );
  }

  static Future<String?> showCreateReport({
    required BuildContext context,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.post_add_outlined,
        size: 64,
        color: AppColors.main,
      ),

      title: 'Thêm loại báo cáo',

      /// ===== FORM =====
      descriptionWidget: FormBuilder(
        key: formKey,
        child: FormBuilderTextField(
          name: 'report_type',
          decoration: const InputDecoration(
            labelText: 'Tên loại báo cáo',
            prefixIcon: Icon(Icons.category_outlined),
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Vui lòng nhập tên loại báo cáo',
            ),
          ]),
        ),
      ),

      /// ===== LƯU =====
      contentTopButton: 'Lưu',
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          final value = state!.value['report_type'] as String;
          Navigator.of(context).pop(value);
        }
      },

      /// ===== HUỶ =====
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        Navigator.of(context).pop();
      },
    );
  }

  /// Hiển thị dialog chọn phương tiện công tác.
  /// Trả về [List<WorkTripVehicleEntry>] đã được lưu, hoặc null nếu huỷ.
  static Future<List<WorkTripVehicleEntry>?> showVehicle({
    required BuildContext context,
    required List<WorkTripTypeVehicle> vehicleTypes,
    List<WorkTripVehicleEntry> initialEntries = const [],
  }) => showWorkTripVehicleDialog(
    context: context,
    vehicleTypes: vehicleTypes,
    initialEntries: initialEntries,
  );

  static Future<bool> showConfirmExit({required BuildContext context}) async {
    bool confirmed = false;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(Icons.exit_to_app, size: 64, color: Colors.orange),
      title: 'Thoát ứng dụng',
      description: 'Bạn có chắc muốn thoát ứng dụng?',
      contentTopButton: 'Thoát',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  static Future<bool> showConfirmDelete({
    required BuildContext context,
    String title = 'Xác nhận xoá',
    String description = 'Bạn có chắc muốn xoá báo cáo này không?',
  }) async {
    bool confirmed = false;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(Icons.delete_outline, size: 64, color: Colors.red),
      title: title,
      description: description,
      contentTopButton: 'Xoá',
      topButtonFunc: () {
        confirmed = true;
        onBack(context); // giống pattern showMailReport
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Hiển thị dialog xác nhận trước khi duyệt / từ chối nhiều phiếu timesheet (Senior).
  /// Trả về `true` nếu người dùng đồng ý, `false` (hoặc dismiss) nếu huỷ.
  static Future<bool> showConfirmSeniorApprove({
    required BuildContext context,
    required int count,
    required bool isApproved,
  }) async {
    bool confirmed = false;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Icon(
        isApproved ? Icons.check_circle_outline : Icons.cancel_outlined,
        size: 56,
        color: isApproved
            ? AppColors.stateSuccessColor
            : AppColors.stateErrorColor,
      ),
      title: isApproved ? 'Xác nhận duyệt' : 'Xác nhận từ chối',
      description:
          'Bạn có chắc chắn muốn ${isApproved ? 'phê duyệt' : 'từ chối'} $count phiếu không?',
      contentTopButton: 'Đồng ý',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog nhập lý do từ chối (Senior) trước khi gọi API.
  /// Trả về chuỗi lý do nếu user bấm Lưu, `null` nếu huỷ.
  static Future<String?> showSeniorDeclineReason({
    required BuildContext context,
    required int count,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.cancel_outlined,
        size: 56,
        color: AppColors.stateErrorColor,
      ),
      title: 'Lý do từ chối',
      descriptionWidget: FormBuilder(
        key: formKey,
        child: FormInputField(
          nameForm: 'decline_reason_form',
          nameTextField: 'decline_reason_field',
          label: 'Nhập lý do từ chối',
          icon: Icons.edit_note,
          isRequired: true,
          maxLines: 4,
          autoExpand: true,
          textInputAction: TextInputAction.newline,
          maxLength: 500,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Vui lòng nhập lý do từ chối',
            ),
            FormBuilderValidators.minLength(
              3,
              errorText: 'Lý do phải có ít nhất 3 ký tự',
            ),
          ]),
        ),
      ),
      description:
          'Bạn sắp từ chối $count phiếu. Vui lòng nhập lý do để gửi kèm phiếu.',
      contentTopButton: 'Lưu',
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          final value = state!.value['decline_reason_field'] as String;
          context.pop(value);
        }
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        context.pop();
      },
    );
  }

  /// Dialog xác nhận TBP duyệt / huỷ duyệt hàng loạt.
  /// Hiển thị số phiếu Senior đã duyệt / chưa duyệt trong lựa chọn.
  /// Trả về `true` nếu user bấm Đồng ý, `false` nếu bấm Huỷ.
  static Future<bool> showConfirmTBPApprove({
    required BuildContext context,
    required int count,
    required bool isApproved,
    int seniorApprovedCount = 0,
    int notSeniorApprovedCount = 0,
  }) async {
    bool confirmed = false;

    Widget? descriptionWidget;
    String? description;
    if (notSeniorApprovedCount > 0) {
      // Có phiếu chưa Senior duyệt → hiện dòng cảnh báo
      descriptionWidget = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$notSeniorApprovedCount bản ghi chưa được Senior duyệt',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.stateErrorColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    } else {
      // Toàn Senior đã duyệt → message đơn giản
      description = 'Bạn có muốn duyệt $count bản ghi đã chọn không?';
    }

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Icon(
        isApproved ? Icons.info_outline : Icons.cancel_outlined,
        size: 56,
        color: isApproved
            ? AppColors.stateInfoColor
            : AppColors.stateErrorColor,
      ),
      title: isApproved ? 'Xác nhận duyệt' : 'Xác nhận huỷ duyệt',
      description: description,
      descriptionWidget: descriptionWidget,
      contentTopButton: 'Đồng ý',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Hiển thị thông báo khi không có bản ghi hợp lệ để huỷ duyệt.
  static void showMessage({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Dialog xác nhận huỷ duyệt TBP.
  /// Trả về `true` nếu user bấm Đồng ý, `false` nếu bấm Huỷ.
  static Future<bool> showConfirmDialog({
    required BuildContext context,
    required String title,
    required String message,
  }) async {
    bool confirmed = false;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.warning_amber_rounded,
        size: 56,
        color: Colors.orange,
      ),
      title: title,
      description: message,
      contentTopButton: 'Đồng ý',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog nhập lý do từ chối (TBP) trước khi gọi API.
  /// Trả về chuỗi lý do nếu user bấm Lưu, `null` nếu huỷ.
  static Future<String?> showTBPDeclineReason({
    required BuildContext context,
    required int count,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.cancel_outlined,
        size: 56,
        color: AppColors.stateErrorColor,
      ),
      title: 'Lý do từ chối',
      descriptionWidget: FormBuilder(
        key: formKey,
        child: FormInputField(
          nameForm: 'decline_reason_form',
          nameTextField: 'decline_reason_field',
          label: 'Nhập lý do từ chối',
          icon: Icons.edit_note,
          isRequired: true,
          maxLines: 4,
          autoExpand: true,
          textInputAction: TextInputAction.newline,
          maxLength: 500,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Vui lòng nhập lý do từ chối',
            ),
            FormBuilderValidators.minLength(
              3,
              errorText: 'Lý do phải có ít nhất 3 ký tự',
            ),
          ]),
        ),
      ),
      description:
          'Bạn sắp từ chối $count phiếu. Vui lòng nhập lý do để gửi kèm phiếu.',
      contentTopButton: 'Lưu',
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          final value = state!.value['decline_reason_field'] as String;
          context.pop(value);
        }
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        context.pop();
      },
    );
  }

  /// Dialog xác nhận duyệt kèm ô ghi chú (không bắt buộc).
  /// Trả về ghi chú (chuỗi rỗng nếu bỏ trống) khi user bấm Đồng ý,
  /// `null` nếu huỷ.
  static Future<String?> showConfirmApproveWithNote({
    required BuildContext context,
    required int count,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.info_outline,
        size: 56,
        color: AppColors.stateInfoColor,
      ),
      title: 'Xác nhận duyệt',
      descriptionWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Bạn có muốn duyệt $count phiếu đã chọn không?',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          FormBuilder(
            key: formKey,
            child: FormInputField(
              nameForm: 'approve_note_form',
              nameTextField: 'approve_note_field',
              label: 'Ghi chú',
              icon: Icons.edit_note,
              maxLines: 4,
              autoExpand: true,
              textInputAction: TextInputAction.newline,
              maxLength: 500,
            ),
          ),
        ],
      ),
      contentTopButton: 'Đồng ý',
      topButtonFunc: () {
        final state = formKey.currentState;
        state?.save();
        final note = (state?.value['approve_note_field'] as String?)?.trim();
        context.pop(note ?? '');
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        context.pop();
      },
    );
  }

  /// Dialog xác nhận huỷ duyệt kèm ô lý do huỷ (bắt buộc).
  /// Trả về lý do khi user bấm Đồng ý, `null` nếu huỷ.
  static Future<String?> showConfirmCancelWithReason({
    required BuildContext context,
    required int count,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.cancel_outlined,
        size: 56,
        color: AppColors.stateErrorColor,
      ),
      title: 'Xác nhận huỷ duyệt',
      descriptionWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Bạn có muốn huỷ duyệt $count phiếu đã chọn không?',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          FormBuilder(
            key: formKey,
            child: FormInputField(
              nameForm: 'cancel_reason_form',
              nameTextField: 'cancel_reason_field',
              label: 'Lý do huỷ',
              icon: Icons.edit_note,
              isRequired: true,
              maxLines: 4,
              autoExpand: true,
              textInputAction: TextInputAction.newline,
              maxLength: 500,
              validator: FormBuilderValidators.required(
                errorText: 'Vui lòng nhập lý do huỷ',
              ),
            ),
          ),
        ],
      ),
      contentTopButton: 'Đồng ý',
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          context.pop((state!.value['cancel_reason_field'] as String).trim());
        }
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        context.pop();
      },
    );
  }

  /// Dialog xác nhận đã kiểm vị trí — gửi kết quả kiểm kê đã nhập lên server.
  ///
  /// [stagedCount] là số sản phẩm đang chờ lưu.
  ///
  /// Trả về `true` nếu người dùng đồng ý, `false` nếu huỷ.
  static Future<bool> showConfirmInventoryCountLocation({
    required BuildContext context,
    required String countCode,
    required int stagedCount,
  }) async {
    bool confirmed = false;

    final code = countCode.trim();

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.verified_outlined,
        size: 64,
        color: AppColors.stateSuccessColor,
      ),
      title: 'Xác nhận đã kiểm vị trí',
      description:
          'Bạn có chắc chắn muốn lưu kết quả kiểm kê cho [$code]?\n\n'
          '$stagedCount sản phẩm đã cập nhật số lượng thực tế sẽ được gửi lên '
          'hệ thống.',
      contentTopButton: 'Xác nhận',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Cảnh báo khi bỏ tick / xoá vị trí của sản phẩm đã xác nhận kiểm kê.
  ///
  /// [countedLocation] là vị trí đã kiểm kê của sản phẩm, [removedLocation] là
  /// vị trí đang bị bỏ tick / xoá — xoá sẽ làm tồn dồn về ô còn lại và gây
  /// lệch số liệu kiểm kê. Chỉ có nút "Đã hiểu".
  static Future<void> showCountedLocationRemovedWarning({
    required BuildContext context,
    required String countedLocation,
    required String removedLocation,
    String buttonLabel = 'Đã hiểu',
  }) async {
    await BaseDialog.oneOptionDialog(
      context: context,
      image: const Icon(
        Icons.warning_amber_rounded,
        size: 64,
        color: AppColors.stateWarningColor,
      ),
      title: 'Không thể bỏ vị trí này',
      descriptionWidget: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppStyles.body2.copyWith(
            color: AppColors.textSecondaryColor,
          ),
          children: [
            const TextSpan(text: 'Vị trí '),
            TextSpan(
              text: countedLocation,
              style: const TextStyle(
                color: AppColors.stateSuccessColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(
              text: ' cũng đang có sản phẩm này và đã được kiểm kê.\n'
                  'Nếu bỏ / xoá vị trí ',
            ),
            TextSpan(
              text: removedLocation,
              style: const TextStyle(
                color: AppColors.stateErrorColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(
              text: ' thì tồn sẽ dồn sang vị trí còn lại, làm chênh lệch '
                  'số liệu kiểm kê. Vui lòng giữ nguyên vị trí đã chọn.',
            ),
          ],
        ),
      ),
      contentButton: buttonLabel,
      onTapFunc: () => onBack(context),
    );
  }

  /// Dialog xác nhận hoàn thành / mở lại một đợt kiểm kê.
  ///
  /// [isComplete] = `true` → xác nhận hoàn thành (cache số lượng tồn kho &
  /// mượn), `false` → mở lại (số lượng tính động theo dữ liệu kho hiện thời).
  ///
  /// Trả về `true` nếu người dùng đồng ý, `false` nếu huỷ.
  static Future<bool> showConfirmInventoryCountComplete({
    required BuildContext context,
    required String countCode,
    required bool isComplete,
  }) async {
    bool confirmed = false;

    final code = countCode.trim();

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Icon(
        isComplete ? Icons.task_alt : Icons.restart_alt,
        size: 64,
        color: isComplete
            ? AppColors.stateSuccessColor
            : AppColors.stateWarningColor,
      ),
      title: isComplete ? 'Xác nhận hoàn thành' : 'Mở lại đợt kiểm kê',
      description: isComplete
          ? 'Bạn có chắc chắn muốn xác nhận hoàn thành đợt kiểm kê [$code]?\n\n'
                'Sau khi hoàn thành, số lượng tồn kho và mượn của các sản phẩm '
                'đã kiểm sẽ được lưu cố định (cache) và không bị biến động '
                'theo xuất/nhập sau này.'
          : 'Bạn có chắc muốn mở lại đợt kiểm kê [$code]?\n\n'
                'Số lượng tồn kho và mượn sẽ được tính động trở lại theo dữ liệu '
                'kho hiện thời.',
      contentTopButton: isComplete ? 'Hoàn thành' : 'Mở lại',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog xác nhận trả bàn test (chỉ áp dụng với phiếu đã duyệt).
  static Future<bool> showConfirmReturn({required BuildContext context}) async {
    bool confirmed = false;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.keyboard_return,
        size: 64,
        color: AppColors.primaryERP,
      ),
      title: 'Xác nhận trả bàn',
      description: 'Bạn có chắc muốn trả bàn test này không?',
      contentTopButton: 'Trả bàn',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  static Future<bool?> showConfirmDeleteSignature({
    required BuildContext context,
    String title = 'Xoá chữ ký',
    String message = 'Bạn có chắc muốn xoá chữ ký này không?',
  }) async {
    bool confirmed = false;

    await BaseDialog.twoOptionHorizontalDialogWithCompany(
      context: context,
      logo: Image.asset(AppImages.logo_login, width: 32, height: 32),
      companyName: "RTC",
      title: title,
      description: message,
      contentLeftButton: 'Xoá',
      leftButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentRightButton: 'Huỷ',
      rightButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog xác nhận lưu phiếu lead bị trùng.
  ///
  /// Hiển thị danh sách mã phiếu lead bị trùng do API `check-duplicate` trả
  /// về. Trả về `true` nếu người dùng xác nhận vẫn lưu, `false` nếu huỷ.
  static Future<bool> showConfirmDuplicateLead({
    required BuildContext context,
    required List<String> codes,
  }) async {
    bool confirmed = false;

    // Danh sách mã phiếu trùng dạng chip, căn giữa, cuộn được khi có quá
    // nhiều bản ghi.
    final codesWidget = ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 180),
      child: SingleChildScrollView(
        child: Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final code in codes)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.30),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.description_outlined,
                        size: 15,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        code,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    final descriptionWidget = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Dữ liệu đã tồn tại trong hệ thống:',
          textAlign: TextAlign.center,
          style: AppStyles.body2.copyWith(
            color: AppColors.neutralText,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: AppUICommons.smallVerticalSpacing),
        codesWidget,
        SizedBox(height: AppUICommons.mediumVerticalSpacing),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.warning.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            'Bạn có chắc muốn lưu phiếu lead bị trùng này?',
            textAlign: TextAlign.center,
            style: AppStyles.body2.copyWith(color: AppColors.neutralText),
          ),
        ),
      ],
    );

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.warning.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.warning_amber_rounded,
          size: 34,
          color: AppColors.warning,
        ),
      ),
      title: 'Phát hiện dữ liệu trùng',
      descriptionWidget: descriptionWidget,
      contentTopButton: 'Vẫn lưu',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog xác nhận xoá phiếu lead.
  ///
  /// Trả về `true` nếu người dùng đồng ý xoá, `false` nếu huỷ.
  static Future<bool> showConfirmDeleteLead({
    required BuildContext context,
    String? leadCode,
  }) async {
    bool confirmed = false;
    final code = (leadCode ?? '').trim();

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.delete_outline,
        size: 56,
        color: AppColors.stateErrorColor,
      ),
      title: 'Xác nhận xoá phiếu lead',
      description: code.isEmpty
          ? 'Bạn có chắc chắn muốn xoá phiếu lead này không?'
          : 'Bạn có chắc chắn muốn xoá phiếu lead $code không?',
      contentTopButton: 'Xoá',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );

    return confirmed;
  }

  /// Dialog xác nhận TT không phù hợp (loại bỏ lead) / huỷ xác nhận TT
  /// không phù hợp (mở lại lead).
  ///
  /// Hiển thị thông tin phiếu lead (mã + công ty) kèm ô nhập lý do/ghi chú.
  /// Trả về nội dung đã nhập nếu người dùng bấm "Lưu", `null` nếu huỷ.
  ///
  /// [isDisqualify] = true → thao tác loại bỏ (màu đỏ, icon khoá, bắt buộc
  /// nhập lý do); `false` → thao tác mở lại (màu xanh, icon mở khoá, ghi chú
  /// không bắt buộc).
  static Future<String?> showLeadStageReasonDialog({
    required BuildContext context,
    required bool isDisqualify,
    String? leadCode,
    String? companyName,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    final code = (leadCode ?? '').trim();
    final company = (companyName ?? '').trim();

    // Màu tương phản: loại bỏ dùng đỏ, mở lại dùng xanh.
    final accentColor = isDisqualify
        ? AppColors.stateErrorColor
        : AppColors.stateSuccessColor;
    final title = isDisqualify
        ? 'Xác nhận TT không phù hợp'
        : 'Huỷ xác nhận TT không phù hợp';
    // Nút xác nhận khác nhau theo thao tác: loại bỏ vs mở lại.
    final confirmText = isDisqualify ? 'Loại bỏ' : 'Mở lại';

    // Thông tin phiếu lead: mã phiếu + tên công ty.
    final leadInfoWidget = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          code.isEmpty ? 'Lead' : 'Lead:$code',
          style: AppStyles.body2.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.neutralText,
          ),
        ),
        if (company.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            company,
            style: AppStyles.body2.copyWith(
              color: AppColors.textSecondaryColor,
            ),
          ),
        ],
      ],
    );

    final descriptionWidget = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormLeftBorderCard(
          icon: isDisqualify ? Icons.block_outlined : Icons.lock_open_outlined,
          iconColor: accentColor,
          borderColor: accentColor,
          backgroundColor: accentColor.withValues(alpha: 0.08),
          child: leadInfoWidget,
        ),
        SizedBox(height: AppUICommons.mediumVerticalSpacing),
        FormBuilder(
          key: formKey,
          child: FormInputField(
            nameForm: 'lead_stage_reason_form',
            nameTextField: 'lead_stage_reason_field',
            // Loại bỏ thì bắt buộc nhập lý do, mở lại chỉ là ghi chú nên không bắt buộc.
            label: isDisqualify ? 'Lý do loại bỏ' : 'Ghi chú',
            icon: Icons.edit_note,
            isRequired: isDisqualify,
            maxLines: 4,
            autoExpand: true,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            maxLength: 500,
            validator: isDisqualify
                ? FormBuilderValidators.compose([
                    FormBuilderValidators.required(
                      errorText: 'Vui lòng nhập lý do loại bỏ',
                    ),
                    FormBuilderValidators.minLength(
                      3,
                      errorText: 'Lý do phải có ít nhất 3 ký tự',
                    ),
                  ])
                : null,
          ),
        ),
      ],
    );

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isDisqualify ? Icons.block_outlined : Icons.lock_open_outlined,
          size: 34,
          color: accentColor,
        ),
      ),
      title: title,
      descriptionWidget: descriptionWidget,
      contentTopButton: confirmText,
      colorTopButton: accentColor,
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          // Mở lại không bắt buộc nhập → ghi chú có thể rỗng.
          final value =
              state!.value['lead_stage_reason_field'] as String? ?? '';
          context.pop(value);
        }
      },
      contentBottomButton: 'Huỷ bỏ',
      colorTextBottomButton: accentColor,
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  /// Dialog nhập lý do / ghi chú cho thao tác chuyển giai đoạn của Lead Sale
  /// (hoàn trả Marketing, không thành công, mở lại lead không thành công).
  ///
  /// Hiển thị thông tin phiếu lead (mã, công ty, Sale hiện tại) kèm ô nhập.
  /// Trả về nội dung đã nhập khi bấm [confirmText], `null` nếu huỷ.
  ///
  /// - [accentColor], [icon]: màu và icon nhận diện thao tác.
  /// - [inputLabel]: nhãn ô nhập (vd "Lý do", "Ghi chú").
  /// - [isRequired] = true → bắt buộc nhập tối thiểu 3 ký tự.
  static Future<String?> showLeadSaleReasonDialog({
    required BuildContext context,
    required String title,
    required String confirmText,
    required Color accentColor,
    required IconData icon,
    required String inputLabel,
    bool isRequired = true,
    String? leadCode,
    String? companyName,
    String? saleName,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();

    final code = (leadCode ?? '').trim();
    final company = (companyName ?? '').trim();
    final sale = (saleName ?? '').trim();
    final companyLine = [
      if (company.isNotEmpty) company,
      if (sale.isNotEmpty) 'Sale hiện tại: $sale',
    ].join(' - ');

    final descriptionWidget = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormLeftBorderCard(
          icon: icon,
          iconColor: accentColor,
          borderColor: accentColor,
          backgroundColor: accentColor.withValues(alpha: 0.08),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                code.isEmpty ? 'Lead' : 'Lead: $code',
                style: AppStyles.body2.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.neutralText,
                ),
              ),
              if (companyLine.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  companyLine,
                  style: AppStyles.body2.copyWith(
                    color: AppColors.textSecondaryColor,
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: AppUICommons.mediumVerticalSpacing),
        FormBuilder(
          key: formKey,
          child: FormInputField(
            nameForm: 'lead_sale_reason_form',
            nameTextField: 'lead_sale_reason_field',
            label: inputLabel,
            icon: Icons.edit_note,
            isRequired: isRequired,
            maxLines: 4,
            autoExpand: true,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            maxLength: 500,
            validator: isRequired
                ? FormBuilderValidators.compose([
                    FormBuilderValidators.required(
                      errorText: 'Vui lòng nhập ${inputLabel.toLowerCase()}',
                    ),
                    FormBuilderValidators.minLength(
                      3,
                      errorText: '$inputLabel phải có ít nhất 3 ký tự',
                    ),
                  ])
                : null,
          ),
        ),
      ],
    );

    return await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 34, color: accentColor),
      ),
      title: title,
      descriptionWidget: descriptionWidget,
      contentTopButton: confirmText,
      colorTopButton: accentColor,
      topButtonFunc: () {
        final state = formKey.currentState;
        if (state?.saveAndValidate() ?? false) {
          final value = state!.value['lead_sale_reason_field'] as String? ?? '';
          context.pop(value.trim());
        }
      },
      contentBottomButton: 'Huỷ bỏ',
      colorTextBottomButton: accentColor,
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  static Future<void> showCancelBooking({
    required BuildContext context,
    VoidCallback? onConfirm,
  }) {
    return BaseDialog.twoOptionVerticalDialog(
      context: context,
      description: 'Bạn có chắc chắn muốn huỷ đăng ký đặt xe?',

      /// 🖼 Icon / Image huỷ
      image: Image.asset(AppImages.logo_login, width: 40, height: 40),

      /// Chỉ đóng dialog một lần — `context.pop` + `onBack` lần hai sẽ pop luôn route phía dưới.
      topButtonFunc: () {
        onBack(context);
        onConfirm?.call();
      },

      /// ⚪ Nút thoát
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  static Future<void> showNotificationLeave({
    required BuildContext context,
    VoidCallback? onConfirm,
  }) {
    return BaseDialog.twoOptionVerticalDialog(
      context: context,
      title: "Ghi chú",
      descriptionWidget: FormLeftBorderCard(
        icon: Icons.warning_amber_outlined,
        borderColor: Colors.red,
        backgroundColor: Colors.red.shade50,
        borderWidth: 4,
        child: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
            children: [
              TextSpan(
                text: '• Nghỉ phép (P): ',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text:
                    'Đăng ký trên ứng dụng trước 19h ngày liền trước ngày nghỉ, '
                    'quỹ phép phải còn dương tại thời điểm xin nghỉ (không ứng phép). '
                    'Nhân sự đang thử việc được tính phép nhưng chưa được sử dụng, '
                    'không hoàn phép nếu không ký HĐLĐ chính thức.\n\n',
              ),
              TextSpan(
                text: '• Nghỉ không lương (Ro): ',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text:
                    'Xin nghỉ sau 19h của ngày liền trước ngày nghỉ hoặc khi không còn phép.\n\n',
              ),
              TextSpan(
                text: '• Nghỉ việc riêng có hưởng lương (R): ',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text:
                    'NLĐ kết hôn (03 ngày); Con NLĐ kết hôn (01 ngày); '
                    'Cha/Mẹ/Vợ/Chồng/Con mất (03 ngày).',
              ),
            ],
          ),
        ),
      ),
      image: Image.asset(AppImages.logo_login, width: 40, height: 40),
      topButtonFunc: () {
        onBack(context);
        onConfirm?.call();
      },
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  static Future<void> showNotificationOvertime({
    required BuildContext context,
    VoidCallback? onConfirm,
  }) {
    return BaseDialog.twoOptionVerticalDialog(
      context: context,
      title: "Lưu ý",
      descriptionWidget: FormLeftBorderCard(
        icon: Icons.warning_amber_outlined,
        borderColor: Colors.red,
        backgroundColor: Colors.red.shade50,
        borderWidth: 4,
        child: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
            children: [
              TextSpan(
                text:
                    '• Thời gian làm thêm không tính thời gian ăn ca, nghỉ giữa giờ, đợi xe, '
                    'ngồi trên xe khi đi công tác (không bao gồm Lái xe).\n\n'
                    '• Thời gian làm thêm tại văn phòng được tính từ 18:00.\n\n'
                    '• Làm thêm đến 20:00 được hưởng phụ cấp ăn tối.\n\n'
                    '• CBNV cần khai báo đúng quy định. Trường hợp quên khai báo công có thể '
                    'khai báo bổ sung. Nếu quên khai báo/chấm công từ 3 lần/tháng sẽ bị trừ 100% PCCC.',
              ),
            ],
          ),
        ),
      ),
      image: Image.asset(AppImages.logo_login, width: 40, height: 40),
      topButtonFunc: () {
        onBack(context);
        onConfirm?.call();
      },
      bottomButtonFunc: () {
        onBack(context);
      },
    );
  }

  /// Hiển thị thông báo quy định điền giờ hành chính / giờ OT.
  /// Dùng cho màn tạo báo cáo để nhắc người dùng không cộng dồn giờ OT
  /// vào ô "Số giờ".
  static Future<void> showNotificationWorkingHoursRule({
    required BuildContext context,
    VoidCallback? onConfirm,
  }) {
    return BaseDialog.oneOptionDialog(
      context: context,
      image: const Icon(
        Icons.schedule_outlined,
        size: 44,
        color: AppColors.primaryERP,
      ),
      title: 'Quy định điền giờ',
      descriptionWidget: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: const TechHoursRuleContent(),
      ),
      contentButton: 'Đã hiểu',
      onTapFunc: () {
        onBack(context);
        onConfirm?.call();
      },
    );
  }

  static Future<Map<String, dynamic>?> showApproveTask({
    required BuildContext context,
    String title = 'Xác nhận duyệt công việc',
    String? initialComment,
    bool isCommentRequired = false,
    int initialRating = 5,
    void Function(int rating, String? comment)? onConfirm,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();
    int selectedRating = initialRating;
    Map<String, dynamic>? result;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.check_circle_outline,
        size: 64,
        color: AppColors.stateSuccessColor,
      ),
      title: title,
      descriptionWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Đánh giá hoàn thành',
            style: AppStyles.body2.copyWith(
              color: AppColors.textSecondaryColor,
            ),
          ),
          SizedBox(height: AppUICommons.smallVerticalSpacing),
          StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () {
                      setState(() {
                        selectedRating = index + 1;
                      });
                    },
                    icon: Icon(
                      index < selectedRating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 36,
                      color: AppColors.stateWarningColor,
                    ),
                  );
                }),
              );
            },
          ),
          SizedBox(height: AppUICommons.smallVerticalSpacing),
          FormBuilder(
            key: formKey,
            child: FormBuilderTextField(
              name: 'comment',
              initialValue: initialComment,
              decoration: InputDecoration(
                labelText: isCommentRequired ? 'Nhận xét *' : 'Nhận xét',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppUICommons.mediumRadius,
                  ),
                ),
              ),
              maxLines: 3,
              validator: isCommentRequired
                  ? FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                        errorText: 'Vui lòng nhập nhận xét',
                      ),
                    ])
                  : null,
            ),
          ),
        ],
      ),
      contentTopButton: 'Xác nhận',
      topButtonFunc: () {
        final formState = formKey.currentState;
        if (formState?.saveAndValidate() ?? false) {
          final comment = formState!.value['comment'] as String?;
          result = {
            'rating': selectedRating,
            'comment': comment?.isNotEmpty == true ? comment : null,
          };
          onConfirm?.call(selectedRating, comment);
          onBack(context);
        }
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        onBack(context);
      },
    );

    return result;
  }

  static Future<Map<String, dynamic>?> showRejectTask({
    required BuildContext context,
    String title = 'Lý do từ chối',
    String? initialReason,
    void Function(String reason)? onConfirm,
  }) async {
    final formKey = GlobalKey<FormBuilderState>();
    Map<String, dynamic>? result;

    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(Icons.cancel_outlined, size: 64, color: Colors.red),
      title: title,
      descriptionWidget: FormBuilder(
        key: formKey,
        child: FormBuilderTextField(
          name: 'reason',
          initialValue: initialReason,
          decoration: InputDecoration(
            labelText: 'Lý do từ chối *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppUICommons.mediumRadius),
            ),
          ),
          maxLines: 4,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Vui lòng nhập lý do từ chối',
            ),
          ]),
        ),
      ),
      contentTopButton: 'Xác nhận',
      topButtonFunc: () {
        final formState = formKey.currentState;
        if (formState?.saveAndValidate() ?? false) {
          final reason = formState!.value['reason'] as String;
          result = {'reason': reason};
          onConfirm?.call(reason);
          onBack(context);
        }
      },
      contentBottomButton: 'Huỷ',
      bottomButtonFunc: () {
        onBack(context);
      },
    );

    return result;
  }

  // static Future<dynamic> showRequestStoragePermissionDialog(
  //     BuildContext context,
  //     ) {
  //   return BaseDialog.oneOptionDialog(
  //     context: context,
  //     image: Assets.icon.iconDownChapter.svg(height: 100.w, width: 100.w),
  //     description:
  //     'request_permission.please_allow_storage_access_to_load_book_data'
  //         .tr(),
  //     contentButton: 'common.understand'.tr(),
  //     onTapFunc: () {
  //       if (context.mounted) {
  //         context.router.maybePop();
  //       } else {
  //         try {
  //           Navigator.of(context, rootNavigator: true)
  //               .context
  //               .router
  //               .maybePop();
  //         } catch (e) {
  //           if (kDebugMode) {
  //             print('error pop to home: $e');
  //           }
  //         }
  //       }
  //     },
  //   );
  // }

  // static Future<dynamic> showRequestCameraPermissionDialog(
  //     BuildContext context, {
  //       String? description,
  //     }) {
  //   return BaseDialog.oneOptionDialog(
  //     context: context,
  //     image: Assets.icon.iconCamera.svg(height: 100.w, width: 100.w),
  //     description:
  //     description ?? 'request_permission.please_allow_camera_access'.tr(),
  //     contentButton: 'common.understand'.tr(),
  //     haveCancelBottomBtn: true,
  //     onTapFunc: () {
  //       if (context.mounted) {
  //         context.router.maybePop(true);
  //       } else {
  //         try {
  //           Navigator.of(context, rootNavigator: true)
  //               .context
  //               .router
  //               .maybePop(true);
  //         } catch (e) {
  //           if (kDebugMode) {
  //             print('error pop to home: $e');
  //           }
  //         }
  //       }
  //     },
  //   );
  // }

  // static Future<dynamic> showRequestNotiPermissionDialog(
  //     BuildContext context, {
  //       void Function()? cancelButton,
  //       required void Function()? settingsButton,
  //     }) {
  //   return BaseDialog.yesNoDialog(
  //     context: context,
  //     image: Lottie.asset(
  //       Assets.lotties.notiError.path,
  //       width: 100.h,
  //     ),
  //     title: 'common.error'.tr(),
  //     description:
  //     'dialog_service.to_use_this_feature_Please_allow_access_to_notification_permissions'
  //         .tr(),
  //     noFunc: cancelButton,
  //     yesFunc: settingsButton,
  //     contentYesFunc: 'dialog_service.setting'.tr(),
  //   );
  // }

  // static Future<dynamic> showRemoveDialog(
  //     BuildContext context, {
  //       Widget? image,
  //       String? title,
  //       TextStyle? titleStyle,
  //       String? description,
  //       TextStyle? descriptionStyle,
  //       void Function()? cancelFunc,
  //       String? contentCancelFunc,
  //       Color? colorTextCancel,
  //       Color? colorCancelButton,
  //       required void Function()? removeFunc,
  //       String? contentRemoveFunc,
  //       Color? colorRemoveButton,
  //       Color? colorTextRemoveButton,
  //       bool? hiddenShadowDialog,
  //     }) {
  //   return BaseDialog.yesNoDialog(
  //       context: context,
  //       image: image ?? Assets.icon.bookDelete.svg(),
  //       title: title ?? 'common.delete'.tr(),
  //       titleStyle: titleStyle,
  //       description:
  //       description ?? 'dialog_service.do_you_really_want_to_delete'.tr(),
  //       descriptionStyle: descriptionStyle,
  //       noFunc: cancelFunc,
  //       contentNoFunc: contentCancelFunc,
  //       colorNoButton: colorCancelButton,
  //       colorTextNoButton: colorTextCancel,
  //       yesFunc: removeFunc,
  //       colorYesButton: colorRemoveButton,
  //       colorTextYesButton: colorTextRemoveButton,
  //       contentYesFunc: contentRemoveFunc ?? 'common.delete'.tr(),
  //       hiddenShadowDialog: hiddenShadowDialog);
  // }
  //
  // static Future<void> showDialogLogin(BuildContext context,
  //     {String? title,
  //       String? content,
  //       String? contentBtn1,
  //       String? contentBtn2}) {
  //   return BaseDialog.twoOptionVerticalDialog(
  //     context: context,
  //     haveCancelBottomBtn: true,
  //     heading: 'common.login'.tr(),
  //     image: Assets.icon.loginIcon.svg(height: 80.h),
  //     description: 'dialog_service.login_to_continue'.tr(),
  //     contentTopButton: 'dialog_service.login_now'.tr(),
  //     topButtonFunc: () async {
  //       final rootContext = context.router.navigatorKey.currentContext;
  //       if (rootContext != null) {
  //         Navigator.of(context, rootNavigator: true).pop();
  //         rootContext.router.replaceAll([const LoginScreenRoute()]);
  //       }
  //     },
  //     contentBottomButton: 'dialog_service.support'.tr(),
  //     bottomButtonFunc: () => goToFanPageMessenger(context),
  //   );
  // }

  // static void showLoadingDialog(BuildContext context, {String? message}) {
  //   EasyLoading.instance
  //     ..loadingStyle = EasyLoadingStyle.custom
  //     ..backgroundColor = Colors.white
  //     ..indicatorColor = AppColors.main
  //     ..textColor = AppColors.black
  //     ..textStyle = AppStyles.body1.copyWith(fontWeight: FontWeight.w600)
  //     ..radius = 16.r
  //     ..textPadding = EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h)
  //     ..contentPadding = EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h);
  //   EasyLoading.show(
  //     maskType: EasyLoadingMaskType.black,
  //     status: message,
  //   );
  // }

  // static void hideLoadingDialog(BuildContext context) {
  //   EasyLoading.dismiss();
  // }

  // static Future<void> showDialogLostInternetConnection(
  //     BuildContext context, {
  //       String? title,
  //       String? content,
  //       String? contentBtn1,
  //       String? contentBtn2,
  //       Function()? onPressedBtn1,
  //       Function()? onPressedBtn2,
  //     }) {
  //   return showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (context) {
  //       bool pushToHome = false;
  //       ValueNotifier<bool> canPopNotify = ValueNotifier(false);
  //       InternetCheckerService internetCheckerService =
  //       getIt<InternetCheckerService>();
  //       StreamSubscription<bool> internetConnectionSubscription =
  //       internetCheckerService.internetStatusStream
  //           .listen((bool isInternetConnected) async {
  //         canPopNotify.value = isInternetConnected;
  //       });
  //       return ValueListenableBuilder(
  //           valueListenable: canPopNotify,
  //           builder: (context, canPop, child) {
  //             if (pushToHome) {
  //               context.router.maybePop();
  //               getIt<EventBus>().fire(
  //                 ChangeHomePage(0),
  //               );
  //               context.router.replaceAll([HomeRoute()]);
  //             }
  //             return PopScope(
  //               canPop: canPop,
  //               onPopInvokedWithResult: (didPop, result) =>
  //                   internetConnectionSubscription.cancel(),
  //               child: Dialog(
  //                 insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
  //                 backgroundColor: Colors.transparent,
  //                 elevation: 0.0,
  //                 child: Container(
  //                   padding:
  //                   EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 20.h)
  //                       .copyWith(top: 30.h),
  //                   decoration: BoxDecoration(
  //                     color: AppColors.white,
  //                     borderRadius: BorderRadius.circular(24.r),
  //                   ),
  //                   child: Column(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       Column(
  //                         children: [
  //                           Assets.icon.noInternet.svg(
  //                               height: 70.h,
  //                               width: 70.w,
  //                               colorFilter: const ColorFilter.mode(
  //                                   AppColors.stateSuccessColor,
  //                                   BlendMode.srcIn)),
  //                           SizedBox(height: 16.h),
  //                           Text(
  //                             title ??
  //                                 'dialog_service.lost_internet_connection'
  //                                     .tr(),
  //                             style: AppStyles.titleDetail.copyWith(
  //                                 fontSize: 24.sp, color: AppColors.black),
  //                             textAlign: TextAlign.center,
  //                           ),
  //                           SizedBox(height: 6.h),
  //                           Text(
  //                             content ??
  //                                 'dialog_service.please_check_internet_connection_and_try_again'
  //                                     .tr(),
  //                             style: AppStyles.body1
  //                                 .copyWith(fontWeight: FontWeight.w300),
  //                             textAlign: TextAlign.center,
  //                           ),
  //                         ],
  //                       ),
  //                       SizedBox(height: 40.h),
  //                       ButtonDialog(
  //                         text:
  //                         contentBtn1 ?? 'dialog_service.back_to_home'.tr(),
  //                         bgColor: AppColors.main,
  //                         borderRadius: 24.r,
  //                         textStyle: AppStyles.button1
  //                             .copyWith(color: AppColors.white),
  //                         buttonFn: () {
  //                           getIt<EventBus>().fire(ChangeHomePage(0));
  //                           pushToHome = true;
  //                           if (canPopNotify.value == true) {
  //                             canPopNotify.value = false;
  //                           }
  //                           canPopNotify.value = true;
  //                         },
  //                       ),
  //                       SizedBox(height: 8.h),
  //                       ButtonDialog(
  //                         text: contentBtn2 ?? 'dialog_service.retry'.tr(),
  //                         bgColor: AppColors.white,
  //                         borderRadius: 24.r,
  //                         textStyle:
  //                         AppStyles.button1.copyWith(color: AppColors.main),
  //                         buttonFn: () async {
  //                           DialogService.showLoadingDialog(context);
  //                           await Future.delayed(
  //                             const Duration(seconds: 3),
  //                                 () {
  //                               if (context.mounted) {
  //                                 DialogService.hideLoadingDialog(context);
  //                               }
  //                               if (canPop && context.mounted) {
  //                                 context.router.maybePop();
  //                               }
  //                             },
  //                           );
  //                         },
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             );
  //           });
  //     },
  //   );
  // }
  //
  //
  // static Future<void> showDialogDisconnect(
  //     BuildContext context, {
  //       String? title,
  //       String? content,
  //       String? contentBtn1,
  //     }) {
  //   return BaseDialog.oneOptionDialog(
  //     context: context,
  //     image: Assets.icon.noInternet.svg(
  //       height: 70.h,
  //       width: 70.w,
  //     ),
  //     title: title ?? 'dialog_service.lost_internet_connection'.tr(),
  //     titleStyle: AppStyles.titleDetail
  //         .copyWith(fontSize: 24.sp, color: AppColors.main),
  //     description: content ??
  //         'dialog_service.please_select_exit_to_initialize_new_room_when_network_is_stable'
  //             .tr(),
  //     descriptionStyle: AppStyles.body1.copyWith(fontWeight: FontWeight.w300),
  //     contentButton: contentBtn1 ?? 'common.exit'.tr(),
  //     onTapFunc: () {
  //       DeviceTypeHandler.isMobile
  //           ? context.router.pushAndPopUntil(ModeBattleRoute(),
  //           predicate: (route) => route.settings.name == AppRoutesName.home)
  //           : context.router.replaceAll([HomeRoute()]);
  //     },
  //     colorButton: AppColors.main,
  //   );
  // }
}
