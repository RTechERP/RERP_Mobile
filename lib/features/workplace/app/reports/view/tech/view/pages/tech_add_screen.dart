import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../../../../../../../base/bloc/index.dart';
import '../../../../../../../../base/widgets/base_scaffold.dart';
import '../../../../../../../../base/widgets/base_widget.dart';
import '../../../../../../../../common/app_theme/index.dart';
import '../../../../../../../../common/enums/index.dart';
import '../../../../../../../../common/helpers/index.dart';
import '../../../../../../../../common/utils/dialog/dialog_service.dart';
import '../../../../../../../../common/utils/snack_bar_helper.dart';
import '../../../../../../../../common/widgets/buttons/custom_text_button.dart';
import '../../../../../../../../common/widgets/form/index.dart';
import '../../../../../../../../routes/route_names.dart';
import '../../../../data/datasource/models/report_model.dart';
import '../../data/tech_location.dart';
import '../../data/tech_model.dart';
import '../bloc/tech_bloc.dart';
import '../widgets/tech_add_work_item.dart';
import '../widgets/tech_admin_hours_chip.dart';
import '../widgets/tech_history_problems_card.dart';
import '../widgets/tech_hours_rule_button.dart';
import '../widgets/tech_location_choice_group.dart';

class TechAddScreen extends StatefulWidget {
  final List<CopyNullResponse>? copyItems;
  final List<ProjectResponse>? rtcProject; // Thêm biến rtcProject

  const TechAddScreen({super.key, this.copyItems, this.rtcProject});

  @override
  State<TechAddScreen> createState() => _TechAddScreenState();
}

class _TechAddScreenState
    extends BaseState<TechAddScreen, TechEvent, TechState, TechBloc> {
  final _screenFormKey = GlobalKey<FormBuilderState>();
  bool _showExtraInfo = false;

  /// Đã submit mà chưa chọn "Địa điểm làm việc" → hiện lỗi dưới nhóm lựa chọn.
  bool _showLocationError = false;

  /// Latch true khi submit gặp lỗi từ API.
  /// Khi true: OS back / AppBar back sẽ hỏi xác nhận trước khi thoát
  /// (báo cáo có thể đã được lưu trên server dù client nhận lỗi).
  /// Reset về false khi người dùng nhấn Submit lại hoặc chọn thoát.
  bool _hasSubmitError = false;

  /// Cờ submit cục bộ của màn hình.
  ///
  /// Bật ngay khi người dùng nhấn Submit để chặn double-tap (bloc chỉ emit
  /// `isSubmitting: true` sau khi event được xử lý, overlay chặn tap quá muộn).
  /// Tắt khi bloc kết thúc submit (thành công hoặc lỗi).
  bool _isSubmitting = false;

  DateTime? _initialReportDate() {
    final now = DateTime.now();

    // 09:00 hôm nay
    final todayAt9 = DateTime(now.year, now.month, now.day, 9);

    // Nếu trước 09:00 => null, sau 09:00 => now
    if (now.isBefore(todayAt9)) return null;
    return now;
  }

  @override
  void initState() {
    super.initState();
    bloc.add(
      TechEvent.initAdd(
        copyItems: widget.copyItems ?? [],
        rtcProject: widget.rtcProject ?? [],
      ),
    );
  }

  @override
  Widget renderUI(BuildContext context) {
    return PopScope(
      // Chỉ chặn thoát khi đang submit. Khi submit lỗi thì vẫn cho thoát
      // nhưng hỏi xác nhận (báo cáo có thể đã lưu trên server).
      canPop: !_isSubmitting && !_hasSubmitError,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        if (_isSubmitting) {
          showMessage(
            context,
            'Đang gửi báo cáo, vui lòng đợi.',
            type: SnackBarType.info,
          );
          return;
        }

        if (_hasSubmitError) {
          final navigator = Navigator.of(context);
          final confirmed = await DialogService.showConfirmDialog(
            context: context,
            title: 'Thoát màn hình?',
            message:
                'Báo cáo có thể đã được lưu trên hệ thống dù gặp lỗi. '
                'Bạn có chắc muốn thoát?',
          );
          if (!confirmed || !mounted) return;
          navigator.pop();
          return;
        }

        Navigator.of(context).pop();
      },
      child: Stack(
        children: [
          BaseScaffold(
            appBar: AppBarCommon(
              title: const Text('Tạo báo cáo'),
              actions: [
                BlocBuilder<TechBloc, TechState>(
                  buildWhen: (prev, curr) => prev.projects != curr.projects,
                  builder: (context, state) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: TechAdminHoursChip(
                      totalHours: TechAdminHoursChip.totalOf(state.projects),
                    ),
                  ),
                ),
                // Nút mở thông báo quy định điền giờ.
                TechHoursRuleButton(
                  onPressed: () {
                    DialogService.showNotificationWorkingHoursRule(
                      context: context,
                    );
                  },
                ),
                const SizedBox(width: 8),
              ],
            ),
            body: BlocBuilder<TechBloc, TechState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Expanded(
                      child: FormBuilder(
                        key: _screenFormKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        initialValue: {'location_type': state.locationType},
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              /// ===== NGÀY =====
                              FormCard(
                                child: FormDateTimePicker(
                                  icon: Icons.calendar_today,
                                  nameForm: 'tech_add_date',
                                  nameTimePicker: 'date_time',
                                  label: 'Ngày báo cáo',
                                  inputType: InputType.date,
                                  initialValue: _initialReportDate(),
                                  format: DateFormat('dd/MM/yyyy'),
                                  isRequired: true,
                                  onChanged: (v) =>
                                      bloc.add(TechEvent.updateDate(v)),
                                  validator: (v) {
                                    if (v == null)
                                      return 'Vui lòng chọn ngày báo cáo';
                                    return null;
                                  },
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// ===== PROJECT + WORK =====
                              FormCard(
                                title: 'Nội dung báo cáo',
                                child: BlocBuilder<TechBloc, TechState>(
                                  buildWhen: (prev, curr) =>
                                      prev.projects != curr.projects ||
                                      prev.expandedWorkIndex !=
                                          curr.expandedWorkIndex ||
                                      prev.selectedProject !=
                                          curr.selectedProject,
                                  builder: (context, state) {
                                    if (state.projects.isEmpty) {
                                      return CustomTextButton(
                                        width: double.infinity,
                                        bgColor: AppColors.grayColor[10],
                                        colorText: AppColors.primaryERPlight,
                                        buttonFn: () {
                                          bloc.add(
                                            const TechEvent.addEmptyProject(),
                                          ); // ✅ đổi event
                                        },
                                        child: const Text('Thêm dự án'),
                                      );
                                    }

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        /// ===== TAB PROJECT =====
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: [
                                              ...state.projects.map((project) {
                                                final isActive =
                                                    project.tempId ==
                                                    state
                                                        .selectedProject
                                                        ?.tempId;

                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        right: 8,
                                                      ),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      bloc.add(
                                                        TechEvent.selectProject(
                                                          tempId:
                                                              project.tempId,
                                                        ),
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                            vertical: 8,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: isActive
                                                            ? AppColors
                                                                  .primaryERP
                                                                  .withValues(
                                                                    alpha: 0.1,
                                                                  )
                                                            : Colors
                                                                  .transparent,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                        border: Border.all(
                                                          color: isActive
                                                              ? AppColors
                                                                    .primaryERP
                                                              : Colors
                                                                    .grey
                                                                    .shade300,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Text(
                                                            project.projectCode ??
                                                                '',
                                                            style: TextStyle(
                                                              color: isActive
                                                                  ? AppColors
                                                                        .primaryERP
                                                                  : Colors
                                                                        .black87,
                                                              fontWeight:
                                                                  isActive
                                                                  ? FontWeight
                                                                        .w600
                                                                  : FontWeight
                                                                        .normal,
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 6,
                                                          ),
                                                          GestureDetector(
                                                            onTap: () {
                                                              bloc.add(
                                                                TechEvent.removeProject(
                                                                  tempId: project
                                                                      .tempId,
                                                                ),
                                                              );
                                                            },
                                                            child: const Icon(
                                                              Icons.close,
                                                              size: 16,
                                                              color: Colors
                                                                  .redAccent,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }),

                                              /// ➕ ADD PROJECT
                                              IconButton(
                                                onPressed: () {
                                                  bloc.add(
                                                    const TechEvent.addEmptyProject(),
                                                  );
                                                },
                                                icon: const Icon(
                                                  Icons.add_circle_outline,
                                                ),
                                                color: AppColors.primaryERP,
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        /// ===== SELECT PROJECT NAME (bind API) =====
                                        if (state.selectedProject != null)
                                          GestureDetector(
                                            key: ValueKey(
                                              'project_${state.selectedProject!.tempId}_${state.selectedProject?.projectId}',
                                            ),
                                            onTap: () {
                                              openSelectBottomSheet(
                                                context: context,
                                                title: 'Chọn dự án',
                                                itemsStream: projectItemsStream(
                                                  bloc,
                                                  selectItems: (state) =>
                                                      state.rtcProject,
                                                ),
                                                displayText: (v) =>
                                                    '${v.projectCode} - ${v.projectName}',
                                                onSelected: (v) {
                                                  final tempId = state
                                                      .selectedProject!
                                                      .tempId;

                                                  bloc.add(
                                                    TechEvent.bindProjectFromApi(
                                                      tempId: tempId,
                                                      apiProject: v,
                                                    ),
                                                  );
                                                  bloc.add(
                                                    TechEvent.selectProject(
                                                      tempId: tempId,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            child: AbsorbPointer(
                                              child: FormInputField(
                                                nameForm:
                                                    'tech_add_project_${state.selectedProject!.tempId}_${state.selectedProject?.projectId}',
                                                nameTextField:
                                                    'tech_project_${state.selectedProject!.tempId}_${state.selectedProject?.projectId}',
                                                label: 'Dự án',
                                                readOnly: true,
                                                icon: Icons.work_outline,
                                                initialValue:
                                                    state
                                                            .selectedProject!
                                                            .projectId !=
                                                        null
                                                    ? '${state.selectedProject!.projectCode} - ${state.selectedProject!.name}'
                                                    : null,
                                                isRequired: true,
                                                validator: (v) {
                                                  if (v == null ||
                                                      v.trim().isEmpty) {
                                                    return 'Vui lòng chọn dự án';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ),

                                        const SizedBox(height: 8),

                                        /// ===== LIST WORK =====
                                        if (state.selectedProject != null)
                                          ...state.selectedProject!.works
                                              .asMap()
                                              .entries
                                              .map((entry) {
                                                final wIndex = entry.key;
                                                final work = entry.value;

                                                final hasData =
                                                    work.mission.isNotEmpty;
                                                final codeText =
                                                    work.code.isNotEmpty
                                                    ? work.code
                                                    : 'Công việc ${wIndex + 1}';

                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        bottom: 8.0,
                                                      ),
                                                  child: TechAddWorkItem(
                                                    key: ValueKey(work.id),
                                                    report: work,
                                                    readonly: false,
                                                    title: hasData
                                                        ? codeText
                                                        : 'Công việc ${wIndex + 1}',
                                                    index: wIndex,
                                                    isExpanded:
                                                        state
                                                            .expandedWorkIndex ==
                                                        wIndex,
                                                    onToggleExpand: () {
                                                      bloc.add(
                                                        TechEvent.expandWork(
                                                          index: wIndex,
                                                        ),
                                                      );
                                                    },
                                                    onDelete: () {
                                                      bloc.add(
                                                        TechEvent.removeWork(
                                                          index: wIndex,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                );
                                              }),

                                        const SizedBox(height: 8),

                                        /// ===== ADD WORK =====
                                        Center(
                                          child: InkResponse(
                                            onTap: () {
                                              bloc.add(
                                                const TechEvent.addWork(),
                                              );
                                            },
                                            radius: 28,
                                            child: const Icon(
                                              Icons.add_circle_outline,
                                              size: 32,
                                              color: AppColors.primaryERP,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 8),

                              FormCard(
                                child: FormInputField(
                                  icon: Icons.next_plan_outlined,
                                  nameForm: 'tech_add_next_plan',
                                  nameTextField: 'next_plan',
                                  label: 'Kế hoạch ngày tiếp theo',
                                  autoExpand: true,
                                  keyboardType: TextInputType.multiline,
                                  textInputAction: TextInputAction
                                      .newline, // ⬅ Enter xuống dòng
                                  initialValue: state.planNextDay ?? '',
                                  onChanged: (v) {
                                    if (v == null) return;

                                    bloc.add(TechEvent.updatePlanNextDay(v));
                                  },
                                  isRequired: true,
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return 'Vui lòng nhập kế hoạch ngày tiếp theo';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// ===== LOCATION =====
                              FormCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TechLocationChoiceGroup(
                                      name: 'location_type',
                                      label: 'Địa điểm làm việc',
                                      icon: Icons.location_on_outlined,
                                      options: TechLocation.options,
                                      initialValue: state.locationType,
                                      isRequired: true,
                                      showError: _showLocationError &&
                                          (state.locationType == null ||
                                              state.locationType!
                                                  .trim()
                                                  .isEmpty),
                                      selectedColor: AppColors.primaryERP,
                                      columns: 2,
                                      onChanged: (v) {
                                        if (v == null) return;
                                        if (_showLocationError) {
                                          setState(
                                            () => _showLocationError = false,
                                          );
                                        }
                                        bloc.add(
                                          TechEvent.updateLocation(type: v),
                                        );
                                      },
                                    ),
                                    if (state.locationType ==
                                        TechLocation.site) ...[
                                      const SizedBox(height: 12),
                                      FormInputField(
                                        icon: Icons.location_on_outlined,
                                        nameForm: 'tech_add_location',
                                        nameTextField:
                                            'tech_add_other_location',
                                        label: 'Địa điểm công tác',
                                        initialValue: state.siteLocation,
                                        isRequired: true,
                                        validator: (v) {
                                          if (v == null || v.trim().isEmpty) {
                                            return 'Vui lòng nhập địa điểm công tác';
                                          }
                                          return null;
                                        },
                                        onChanged: (v) {
                                          bloc.add(
                                            TechEvent.updateLocation(
                                              type: TechLocation.site,
                                              value: v,
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// ===== EXTRA INFO =====
                              FormCard(
                                title: 'Thông tin bổ sung',
                                child: Column(
                                  children: [
                                    InkWell(
                                      onTap: () => setState(
                                        () => _showExtraInfo = !_showExtraInfo,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            _showExtraInfo
                                                ? Icons
                                                      .keyboard_arrow_up_rounded
                                                : Icons
                                                      .keyboard_arrow_down_rounded,
                                            color: AppColors.primaryERP,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            _showExtraInfo
                                                ? 'Ẩn thông tin bổ sung'
                                                : 'Hiện thông tin bổ sung',
                                            style: const TextStyle(
                                              color: AppColors.primaryERP,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    if (_showExtraInfo) ...[
                                      const SizedBox(height: 8),
                                      FormInputField(
                                        icon: Icons.report_problem_outlined,
                                        nameForm: 'tech_add_problem',
                                        nameTextField: 'problem',
                                        label: 'Vấn đề phát sinh',
                                        maxLines: 1,
                                        keyboardType: TextInputType.multiline,
                                        textInputAction: TextInputAction
                                            .newline, // ⬅ Enter xuống dòng
                                        initialValue: state.problem ?? '',
                                        onChanged: (v) {
                                          bloc.add(
                                            TechEvent.updateExtraInfo(
                                              problem: v,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 8),

                                      FormInputField(
                                        icon: Icons.report_problem_outlined,
                                        nameForm: 'tech_add_problem_solve',
                                        nameTextField: 'problem_solve',
                                        label: 'Hướng giải quyết',
                                        maxLines: 1,
                                        keyboardType: TextInputType.multiline,
                                        textInputAction: TextInputAction
                                            .newline, // ⬅ Enter xuống dòng
                                        initialValue: state.problemSolve ?? '',
                                        onChanged: (v) {
                                          bloc.add(
                                            TechEvent.updateExtraInfo(
                                              problemSolve: v,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 8),

                                      FormInputField(
                                        icon: Icons.report_problem_outlined,
                                        nameForm: 'tech_add_backlog',
                                        nameTextField: 'block',
                                        label: 'Tồn đọng',
                                        maxLines: 1,
                                        keyboardType: TextInputType.multiline,
                                        textInputAction: TextInputAction
                                            .newline, // ⬅ Enter xuống dòng
                                        initialValue: state.backlog ?? '',
                                        onChanged: (v) {
                                          bloc.add(
                                            TechEvent.updateExtraInfo(
                                              backlog: v,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 8),

                                      FormInputField(
                                        icon: Icons.report_problem_outlined,
                                        nameForm: 'tech_add_note',
                                        nameTextField: 'note',
                                        label: 'Ghi chú/Lý do tồn đọng',
                                        maxLines: 1,
                                        keyboardType: TextInputType.multiline,
                                        textInputAction: TextInputAction
                                            .newline, // ⬅ Enter xuống dòng
                                        initialValue: state.note ?? '',
                                        onChanged: (v) {
                                          bloc.add(
                                            TechEvent.updateExtraInfo(note: v),
                                          );
                                        },
                                      ),
                                    ],

                                    /// ===== CÁC PHÁT SINH (UI riêng) =====
                                    /// Ngoài khối "hiện thông tin bổ sung" để phát
                                    /// sinh của hạng mục luôn hiển thị ngay khi có.
                                    const SizedBox(height: 12),
                                    const TechHistoryProblemsCard(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 8.0,
                      ),
                      child: FormActions(
                        mode: FormActionMode.add,
                        submitEnabled: !_isSubmitting,
                        onSubmit: () async {
                          // Chặn double-tap: bloc chỉ emit isSubmitting sau khi
                          // event được xử lý nên cần cờ cục bộ bật ngay tại đây.
                          if (_isSubmitting) return;

                          FocusScope.of(context).unfocus();

                          // Reset trạng thái lỗi của lần submit trước (nếu có) trước khi thử lại
                          setState(() => _hasSubmitError = false);

                          final formState = _screenFormKey.currentState;
                          if (formState == null) return;

                          // Địa điểm làm việc bắt buộc chọn (không còn mặc
                          // định Văn phòng RTC): chưa chọn → chỉ hiện lỗi
                          // dưới field (isRequired) qua _showLocationError,
                          // không showMessage trùng với lỗi đã hiển thị.
                          final pickedLocation =
                              (formState.value['location_type'] as String?) ??
                              state.locationType;
                          if (pickedLocation == null ||
                              pickedLocation.trim().isEmpty) {
                            setState(() => _showLocationError = true);
                            formState.saveAndValidate();
                            return;
                          }

                          final isValid = formState.saveAndValidate();
                          if (!isValid) {
                            FormHelper.focusFirstError(
                              formState: formState,
                              priorityFields: [
                                'tech_add_date', // Ngày báo cáo
                                'tech_add_project', // Dự án
                                'tech_add_category', // Hạng mục
                                'tech_add_total', // Tổng giờ
                                'tech_add_percent', // Tiến độ
                                'tech_add_content', // Nội dung
                                'tech_add_result', // Kết quả
                                'location_type', // Địa điểm làm việc
                              ],
                            );
                            return;
                          }

                          final values = formState.value;

                          final error = ValidateHelper.validateReport<TechWork>(
                            date: values['tech_add_date'] as DateTime?,
                            projectId: state.selectedProject?.projectId ?? 0,
                            works: state.selectedProject?.works ?? [],
                            location: state.location,
                            nextPlan: values['next_plan'] as String?,
                            requireLocationDetail:
                                state.locationType == TechLocation.site,
                            getProjectItemId: (w) => w.projectItemId,
                            getTotalHours: (w) => w.totalHours,
                            getOtHours: (w) => w.totalHourOT,
                            getPercent: (w) => w.percentComplete,
                            getContent: (w) => w.content,
                            getResult: (w) => w.results,
                          );

                          if (error != null) {
                            showMessage(
                              context,
                              error,
                              type: SnackBarType.error,
                            );
                            return;
                          }

                          final pickedDate =
                              values['tech_add_date'] as DateTime;
                          // KHÔNG reset cờ submit trước khi gửi: reset sẽ tắt
                          // overlay và cho phép bắn request trùng trong khi
                          // request trước còn đang chạy.
                          setState(() => _isSubmitting = true);
                          bloc.add(TechEvent.submitReport(pickedDate));
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          BlocListener<TechBloc, TechState>(
            listenWhen: (p, c) =>
                p.submitSuccess != c.submitSuccess ||
                p.status != c.status ||
                p.message != c.message ||
                p.isSubmitting != c.isSubmitting,
            listener: (context, state) async {
              // Đồng bộ cờ submit cục bộ theo state của bloc: bật khi bloc đang
              // gửi, tắt khi bloc kết thúc (kể cả nhánh return sớm như hạng mục
              // chưa đủ thông tin) → mở lại nút Submit và cho phép thoát.
              if (state.isSubmitting && !_isSubmitting) {
                setState(() => _isSubmitting = true);
              } else if (!state.isSubmitting && _isSubmitting) {
                setState(() => _isSubmitting = false);
              }

              if (state.status == BaseStateStatus.failed &&
                  state.message != null &&
                  state.message!.isNotEmpty) {
                // Submit đã kết thúc lỗi → cho phép thử lại.
                setState(() {
                  _isSubmitting = false;
                  _hasSubmitError = true;
                });
                showMessage(context, state.message!, type: SnackBarType.error);
                return;
              }

              if (state.submitSuccess == true) {
                setState(() {
                  _isSubmitting = false;
                  _hasSubmitError = false;
                });
                if (context.mounted) {
                  final formState = _screenFormKey.currentState;
                  final pickedDate =
                      formState?.value['tech_add_date'] as DateTime?;
                  // Build shareText từ state TRƯỚC KHI pop — tránh timing issue
                  final shareText = pickedDate != null
                      ? DialogService.buildMailPreviewText(state, pickedDate)
                      : null;
                  // Truyền date + shareText qua pop()
                  context.pop({'date': pickedDate, 'shareText': shareText});
                }
              }
            },
            child: const SizedBox.shrink(),
          ),

          /// Hạng mục chưa đủ thông tin → chuyển sang màn chỉnh sửa hạng mục
          /// đúng ID để người dùng bổ sung ngày kế hoạch / actual.
          BlocListener<TechBloc, TechState>(
            listenWhen: (p, c) =>
                c.pendingProjectItemEditId != null &&
                p.pendingProjectItemEditId != c.pendingProjectItemEditId,
            listener: (context, state) async {
              final projectItemId = state.pendingProjectItemEditId;
              if (projectItemId == null) return;

              // Reset tín hiệu trước khi điều hướng để không lặp lại.
              bloc.add(const TechEvent.clearPendingProjectItemEdit());

              showMessage(
                context,
                'Hạng mục chưa đủ thông tin, vui lòng cập nhật hạng mục '
                'trước khi báo cáo',
                type: SnackBarType.info,
              );

              await context.push(
                RouteNames.weekplanDetail,
                extra: {'taskId': projectItemId},
              );

              if (!context.mounted) return;

              // Quay lại form → kiểm tra lại hạng mục để cập nhật cờ chặn.
              bloc.add(
                TechEvent.recheckProjectItem(projectItemId: projectItemId),
              );
            },
            child: const SizedBox.shrink(),
          ),
          BlocBuilder<TechBloc, TechState>(
            buildWhen: (p, c) => p.isSubmitting != c.isSubmitting,
            builder: (context, state) {
              if (!state.isSubmitting) {
                return const SizedBox.shrink();
              }

              return Positioned.fill(
                child: AbsorbPointer(
                  absorbing: true,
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
      ),
    );
  }
}
