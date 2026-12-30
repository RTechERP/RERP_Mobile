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
import '../../../../../../../../common/widgets/form/index.dart';
import '../../../../../../../../routes/route_names.dart';
import '../../data/tech_location.dart';
import '../../data/tech_model.dart';
import '../bloc/tech_bloc.dart';
import '../widgets/tech_admin_hours_chip.dart';
import '../widgets/tech_edit_work_item.dart';
import '../widgets/tech_history_problems_card.dart';
import '../widgets/tech_hours_rule_button.dart';
import '../widgets/tech_location_choice_group.dart';

class TechEditScreen extends StatefulWidget {
  final int dailyId;
  const TechEditScreen({super.key, required this.dailyId});

  @override
  State<TechEditScreen> createState() => _TechEditScreenState();
}

class _TechEditScreenState
    extends BaseState<TechEditScreen, TechEvent, TechState, TechBloc> {
  final _screenFormKey = GlobalKey<FormBuilderState>();
  bool _showExtraInfo = false;

  /// Đã submit mà chưa chọn "Địa điểm làm việc" → hiện lỗi dưới nhóm lựa chọn.
  bool _showLocationError = false;

  final TextEditingController _planNextDayController = TextEditingController();

  final TextEditingController _problemController = TextEditingController();

  final TextEditingController _problemSolveController = TextEditingController();

  final TextEditingController _backlogController = TextEditingController();

  final TextEditingController _noteController = TextEditingController();

  final TextEditingController _locationController = TextEditingController();
  @override
  void initState() {
    super.initState();
    bloc.add(TechEvent.loadDetailData(dailyID: widget.dailyId));
  }

  @override
  void dispose() {
    _planNextDayController.dispose();
    _problemController.dispose();
    _problemSolveController.dispose();
    _backlogController.dispose();
    _noteController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget renderUI(BuildContext context) {
    return MultiBlocListener(
      listeners: [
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
            bloc.add(TechEvent.recheckProjectItem(projectItemId: projectItemId));
          },
        ),
        BlocListener<TechBloc, TechState>(
          // Chỉ can thiệp khi locationType đổi qua 'Địa điểm công tác' lần đầu,
          // tránh gán ngược vào controller khi user đang gõ (gây loop event).
          listenWhen: (p, c) =>
              p.locationType != c.locationType &&
              c.locationType == TechLocation.site,
          listener: (context, state) {
            final newValue = state.siteLocation;
            if (_locationController.text != newValue) {
              _locationController.value = TextEditingValue(
                text: newValue,
                selection: TextSelection.collapsed(offset: newValue.length),
              );
            }
          },
        ),
        BlocListener<TechBloc, TechState>(
          listenWhen: (p, c) => p.selectedProject != c.selectedProject,
          listener: (context, state) {
            final work = state.selectedProject?.works.firstOrNull;
            if (work == null) return;
            _planNextDayController.text = state.planNextDay ?? '';
            _problemController.text = work.problem ?? '';
            _problemSolveController.text = work.problemSolve ?? '';
            _backlogController.text = work.backlog ?? '';
            _noteController.text = work.note ?? '';
          },
        ),
      ],
      child: Stack(
        children: [
          BaseScaffold(
            appBar: AppBarCommon(
              title: const Text('Chỉnh sửa báo cáo'),
              onBackTap: () => context.pop(),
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
                if (state.projects.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [
                    Expanded(
                      child: FormBuilder(
                        key: _screenFormKey,
                        // Dữ liệu được nạp bất đồng bộ từ API nên các field
                        // register với giá trị null ở frame đầu. Bật
                        // onUserInteraction sẽ khiến 1 field khác gọi didChange
                        // (mọi field đều validate lại) → field "Kế hoạch ngày
                        // tiếp theo" bị báo lỗi dù đã có dữ liệu.
                        // Validate chỉ chạy khi bấm "Cập nhật" (saveAndValidate).
                        autovalidateMode: AutovalidateMode.disabled,
                        initialValue: {'location_type': state.locationType},
                        child: ListView(
                          padding: const EdgeInsets.all(8),
                          children: [
                            /// ===== NGÀY =====
                            FormCard(
                              child: FormDateTimePicker(
                                icon: Icons.calendar_today,
                                nameForm: 'tech_edit_date',
                                nameTimePicker: 'date_time',
                                label: 'Ngày báo cáo',
                                inputType: InputType.date,
                                format: DateFormat('dd/MM/yyyy'),
                                initialValue: state.dateReport,
                                isRequired: true,
                                onChanged: (v) =>
                                    bloc.add(TechEvent.updateDate(v)),
                                validator: (v) {
                                  if (v == null) return 'Vui lòng chọn ngày';
                                  return null;
                                },
                              ),
                            ),

                            const SizedBox(height: 8),

                            /// ===== PROJECT + WORK =====
                            FormCard(
                              title: 'Dự án',
                              child: BlocBuilder<TechBloc, TechState>(
                                buildWhen: (prev, curr) =>
                                    prev.projects != curr.projects ||
                                    prev.expandedWorkIndex !=
                                        curr.expandedWorkIndex ||
                                    prev.selectedProject !=
                                        curr.selectedProject,
                                builder: (context, state) {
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
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 8,
                                                ),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    bloc.add(
                                                      TechEvent.selectProject(
                                                        tempId: project.tempId,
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
                                                      color: AppColors
                                                          .primaryERP
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),

                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .primaryERP,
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
                                                            color: AppColors
                                                                .primaryERP,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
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
                                                // mới hiện danh sách thay vì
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
                                                  'tech_edit_project_${state.selectedProject!.tempId}_${state.selectedProject?.projectId}',
                                              nameTextField:
                                                  'tech_project_${state.selectedProject!.tempId}_${state.selectedProject?.projectId}',
                                              label: 'Dự án',
                                              readOnly: true,
                                              icon: Icons.work_outline,
                                              initialValue:
                                                  state.selectedProject!.name,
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
                                                padding: const EdgeInsets.only(
                                                  bottom: 8.0,
                                                ),
                                                child: TechEditWorkItem(
                                                  key: ValueKey(work.id),
                                                  report: work,
                                                  readonly: false,
                                                  title: hasData
                                                      ? codeText
                                                      : 'Công việc ${wIndex + 1}',
                                                  index: wIndex,
                                                ),
                                              );
                                            }),
                                    ],
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 8),

                            FormCard(
                              child: FormInputField(
                                icon: Icons.next_plan_outlined,
                                nameForm: 'tech_edit_next_plan',
                                nameTextField: 'next_plan',
                                label: 'Kế hoạch ngày tiếp theo',
                                autoExpand: true,
                                keyboardType: TextInputType.multiline,
                                textInputAction: TextInputAction
                                    .newline, // ⬅ Enter xuống dòng
                                controller: _planNextDayController,
                                // Truyền initialValue để field đăng ký trong form
                                // với giá trị xác định (không phải null) ngay từ
                                // frame đầu, tránh validator bị kích hoạt khi
                                // dữ liệu API chưa kịp về.
                                initialValue: state.planNextDay ?? '',
                                isRequired: true,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Vui lòng nhập kế hoạch';
                                  }
                                  return null;
                                },
                                onChanged: (v) {
                                  if (v == null) return;

                                  bloc.add(TechEvent.updatePlanNextDay(v));
                                },
                              ),
                            ),

                            const SizedBox(height: 8),

                            /// ===== LOCATION =====
                            // Chỉ hiện nhãn "Địa điểm làm việc" của field,
                            // không thêm title "Nơi làm việc" trùng lặp.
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
                                      nameForm: 'tech_edit_location',
                                      nameTextField: 'tech_edit_other_location',
                                      label: 'Địa điểm công tác',
                                      controller: _locationController,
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
                                              ? Icons.keyboard_arrow_up_rounded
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
                                      nameForm: 'tech_edit_problem',
                                      nameTextField: 'problem',
                                      label: 'Vấn đề phát sinh',
                                      autoExpand: true,
                                      keyboardType: TextInputType.multiline,
                                      textInputAction: TextInputAction
                                          .newline, // ⬅ Enter xuống dòng
                                      controller: _problemController,
                                      onChanged: (v) {
                                        if (state.expandedWorkIndex == null) {
                                          return;
                                        }
                                        bloc.add(
                                          TechEvent.updateWork(
                                            index: state.expandedWorkIndex!,
                                            problem: v,
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 8),

                                    FormInputField(
                                      icon: Icons.report_problem_outlined,
                                      nameForm: 'tech_edit_problem_solve',
                                      nameTextField: 'problem_solve',
                                      label: 'Hướng giải quyết',
                                      autoExpand: true,
                                      keyboardType: TextInputType.multiline,
                                      textInputAction: TextInputAction
                                          .newline, // ⬅ Enter xuống dòng
                                      controller: _problemSolveController,
                                      onChanged: (v) {
                                        if (state.expandedWorkIndex == null) {
                                          return;
                                        }
                                        bloc.add(
                                          TechEvent.updateWork(
                                            index: state.expandedWorkIndex!,
                                            problemSolve: v,
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 8),

                                    FormInputField(
                                      icon: Icons.report_problem_outlined,
                                      nameForm: 'tech_edit_backlog',
                                      nameTextField: 'block',
                                      label: 'Tồn động',
                                      autoExpand: true,
                                      keyboardType: TextInputType.multiline,
                                      textInputAction: TextInputAction.newline,
                                      controller: _backlogController,
                                      onChanged: (v) {
                                        if (state.expandedWorkIndex == null) {
                                          return;
                                        }
                                        bloc.add(
                                          TechEvent.updateWork(
                                            index: state.expandedWorkIndex!,
                                            backlog: v,
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 8),

                                    FormInputField(
                                      icon: Icons.report_problem_outlined,
                                      nameForm: 'tech_edit_note',
                                      nameTextField: 'note',
                                      label: 'Ghi chú/Lý do tồn đọng',
                                      autoExpand: true,
                                      keyboardType: TextInputType.multiline,
                                      textInputAction: TextInputAction
                                          .newline, // ⬅ Enter xuống dòng
                                      controller: _noteController,
                                      onChanged: (v) {
                                        if (state.expandedWorkIndex == null) {
                                          return;
                                        }
                                        bloc.add(
                                          TechEvent.updateWork(
                                            index: state.expandedWorkIndex!,
                                            note: v,
                                          ),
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

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 8.0,
                      ),
                      child: FormActions(
                        mode: FormActionMode.edit,

                        onCancel: () {
                          context.pop();
                        },
                        onSave: () async {
                          FocusScope.of(context).unfocus();

                          final formState = _screenFormKey.currentState;
                          if (formState == null) return;

                          // Địa điểm làm việc bắt buộc chọn: chưa có giá trị
                          // (vd báo cáo cũ thiếu Location) → chỉ hiện lỗi
                          // dưới field (isRequired) qua _showLocationError,
                          // không showMessage trùng lỗi đã hiển thị và
                          // không tự mặc định Văn phòng RTC.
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
                                'tech_edit_date',
                                'tech_edit_project',
                                'tech_edit_category',
                                'tech_edit_total',
                                'tech_edit_percent',
                                'tech_edit_content',
                                'tech_edit_result',
                                'location_type',
                              ],
                            );
                            return;
                          }

                          final values = formState.value;

                          final error = ValidateHelper.validateReport<TechWork>(
                            date: values['tech_edit_date'] as DateTime?,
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
                              values['tech_edit_date'] as DateTime;

                          bloc.add(const TechEvent.resetSubmitFlags());
                          bloc.add(
                            TechEvent.submitEditReport(
                              pickedDate,
                              widget.dailyId,
                            ),
                          );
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
                p.message != c.message,
            listener: (context, state) async {
              // Hiển thị lỗi nếu có
              if (state.status == BaseStateStatus.failed &&
                  state.message != null &&
                  state.message!.isNotEmpty) {
                showMessage(context, state.message!, type: SnackBarType.error);
                return;
              }

              // Sau khi Submit thành công, build shareText và trả về màn hình trước
              if (state.submitSuccess == true) {
                if (context.mounted) {
                  final formState = _screenFormKey.currentState;
                  final pickedDate =
                      formState?.value['tech_edit_date'] as DateTime?;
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
          BlocBuilder<TechBloc, TechState>(
            buildWhen: (p, c) => p.isSaving != c.isSaving,
            builder: (context, state) {
              if (!state.isSaving) {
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
