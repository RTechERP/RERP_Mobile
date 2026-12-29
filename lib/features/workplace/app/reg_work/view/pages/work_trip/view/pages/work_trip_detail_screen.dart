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
import '../../../../../../../../../common/extensions/number_extension.dart';
import '../../../../../../../../../common/helpers/index.dart';
import '../../../../../../../../../common/utils/snack_bar_helper.dart'
    show SnackBarType;
import '../../../../../../../../../common/widgets/form/index.dart';
import '../../data/datasource/models/work_trip_model.dart';
import '../bloc/work_trip_bloc.dart';
import '../widgets/work_trip_add_constants.dart';

bool _isSaleDepartment(WorkTripState state) {
  final deptId = state.currentEmployee?.departmentId;
  if (deptId == null) return false;
  return state.saleDepartmentIds.contains(deptId);
}

class WorkTripDetailScreen extends StatefulWidget {
  const WorkTripDetailScreen({super.key, this.item});

  final WorkTripItem? item;

  @override
  State<WorkTripDetailScreen> createState() => _WorkTripDetailScreenState();
}

class _WorkTripDetailScreenState
    extends
        BaseState<
          WorkTripDetailScreen,
          WorkTripEvent,
          WorkTripState,
          WorkTripBloc
        > {
  final _formKey = GlobalKey<FormBuilderState>();
  bool _detailApplied = false;
  bool _autoValidate = false;

  // ── Reactive state ─────────────────────────────────────────────────────────
  int? _selectedTypeId;
  String _selectedTypeName = '';
  double _selectedTypeCost = 0;

  bool _workEarly = false;
  int _overnightType = 0;
  String _overnightLabel = 'Không có';

  int? _selectedProjectId;
  String _selectedProjectText = '';

  // ── Booking vehicle state ──────────────────────────────────────────────────
  int? _bookingVehicleId;
  String _customerName = '';
  String _companyName = '';
  bool _selfVehicle = false;
  bool _hasBookingVehicle() =>
      _bookingVehicleId != null && _bookingVehicleId != 0;

  // ── Vehicle cost from API ──────────────────────────────────────────────────
  double _vehicleCost = 0;
  String _vehicleName = '';
  bool _hasApiVehicleCost = false;

  // ── Computed ───────────────────────────────────────────────────────────────
  double get _earlyDepartFee => _workEarly ? 50000.0 : 0.0;
  double get _overnightFee => _overnightType > 0 ? 35000.0 : 0.0;
  double get _effectiveVehicleCost =>
      (_hasBookingVehicle() || _selfVehicle) ? 0.0 : _vehicleCost;
  double get _totalCost =>
      _selectedTypeCost +
      _effectiveVehicleCost +
      _earlyDepartFee +
      _overnightFee;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final id = widget.item?.id;
      if (id == null) return;
      bloc.add(const WorkTripEvent.clearSubmitState());
      if (bloc.state.approvers.isEmpty ||
          bloc.state.saleDepartmentIds.isEmpty) {
        bloc.add(const WorkTripEvent.initAdd());
      }
      if (bloc.state.selfVehicleList.isEmpty) {
        bloc.add(const WorkTripEvent.loadBookingVehicleList());
      }
      bloc.add(WorkTripEvent.fetchDetail(id: id));
    });
  }

  // ── Apply detail data khi load xong ───────────────────────────────────────

  void _applyDetail(WorkTripDetailItem detail, WorkTripState state) {
    if (_detailApplied) return;
    _detailApplied = true;
    setState(() {
      _selectedTypeId = detail.typeBusiness;
      _selectedTypeName = _typeName(state, detail.typeBusiness);
      _selectedTypeCost = detail.costBussiness ?? 0;
      _workEarly = detail.workEarly ?? false;
      _overnightType = detail.overnightType ?? 0;
      _overnightLabel = _dinnerLabel(detail.overnightType ?? 0);
      _selectedProjectId = detail.projectId;
      _selectedProjectText = _projectName(state, detail.projectId);
      _bookingVehicleId = detail.vehicleBookingId ?? 0;

      final companyVehicle = detail.vehicleId == null || detail.vehicleId == 0
          ? state.workTripVehicles.cast<WorkTripTypeVehicle?>().firstWhere(
              (vehicle) => (vehicle?.vehicleName ?? '').toLowerCase().contains(
                'ô tô công ty',
              ),
              orElse: () => null,
            )
          : state.workTripVehicles.cast<WorkTripTypeVehicle?>().firstWhere(
              (vehicle) => vehicle?.id == detail.vehicleId,
              orElse: () => null,
            );
      _vehicleName =
          companyVehicle?.vehicleName ??
          (detail.vehicleId == null || detail.vehicleId == 0
              ? 'Ô tô công ty'
              : '');

      _hasApiVehicleCost = detail.costVehicle != null;
      // CostVehicle từ API là giá trị chính thức, kể cả khi bằng 0.
      if (detail.costVehicle != null) {
        _vehicleCost = detail.costVehicle!;
      } else if (detail.vehicleId != null && detail.vehicleId != 0) {
        // Chỉ tra danh sách phương tiện khi API không trả về CostVehicle.
        final matchedVehicles = state.workTripVehicles
            .where((v) => v.id == detail.vehicleId)
            .toList();
        _vehicleCost = matchedVehicles.isNotEmpty
            ? (matchedVehicles.first.cost ?? 0)
            : 0;
      } else {
        _vehicleCost = 0;
      }

      // Lấy CompanyNameArrives từ danh sách phiếu đặt xe (cùng employee, cùng ngày).
      // Nếu không tìm thấy (self-vehicle mới được tạo sau detail load) → fallback
      // dùng giá trị customerName/companyName đã lưu trong detail.
      final matchedVehicle = state.selfVehicleList.firstWhere(
        (v) => v.id == _bookingVehicleId,
        orElse: () => const WorkTripSelfVehicle(),
      );
      final companyNameArrives = matchedVehicle.companyNameArrives;
      _customerName =
          (companyNameArrives != null && companyNameArrives.isNotEmpty)
          ? companyNameArrives
          : (detail.customerName ?? '');
      _companyName =
          (companyNameArrives != null && companyNameArrives.isNotEmpty)
          ? companyNameArrives
          : (detail.companyName ?? '');

      // Ưu tiên isSelfTransport, fallback selfVehicle, và tự set true nếu có booking vehicle
      _selfVehicle =
          (detail.isSelfTransport ?? false) ||
          (_bookingVehicleId != null && _bookingVehicleId != 0);
    });

    // Đồng bộ giá trị field "Phiếu đặt xe" (field chỉ tồn tại khi thuộc phòng ban Sale).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _formKey.currentState?.fields['wtd_booking_vehicle_id']?.didChange(
        _hasBookingVehicle() ? _bookingVehicleId.toString() : '',
      );
    });
  }

  // ── Lookup helpers ─────────────────────────────────────────────────────────

  String _approverName(WorkTripState state, int? approvedId) {
    if (approvedId == null) return widget.item?.approvedName ?? '';
    try {
      final found = state.approvers.firstWhere(
        (a) => (a.employeeId ?? a.id) == approvedId || a.id == approvedId,
      );
      return '${found.code ?? ''} - ${found.fullName ?? ''}'.trim();
    } catch (_) {
      return widget.item?.approvedName ?? '';
    }
  }

  String _typeName(WorkTripState state, int? typeBusiness) {
    if (typeBusiness == null) return widget.item?.typeName ?? '';
    try {
      final found = state.workTripTypes.firstWhere((t) => t.id == typeBusiness);
      return found.typeName ?? widget.item?.typeName ?? '';
    } catch (_) {
      return widget.item?.typeName ?? '';
    }
  }

  String _projectName(WorkTripState state, int? projectId) {
    if (projectId == null || projectId == 0) return '';
    try {
      final found = state.workTripProjects.firstWhere((p) => p.id == projectId);
      return '${found.projectCode ?? ''} - ${found.projectName ?? ''}'.trim();
    } catch (_) {
      return widget.item?.projectText ?? '';
    }
  }

  String _bookingVehicleLabel(WorkTripState state) {
    if (!_hasBookingVehicle()) return '';
    final matched = state.selfVehicleList.firstWhere(
      (v) => v.id == _bookingVehicleId,
      orElse: () => const WorkTripSelfVehicle(),
    );
    // Chỉ hiển thị khi tìm thấy trong list với displayLabel
    if (matched.id != null &&
        matched.displayLabel != null &&
        matched.displayLabel!.isNotEmpty) {
      return matched.displayLabel!;
    }
    return '';
  }

  /// Đồng bộ customer/company/selfVehicle từ `selfVehicleList` sau khi detail đã apply
  /// (trong trường hợp danh sách phiếu đặt xe tải chậm hơn chi tiết).
  void _syncBookingVehicleFields(WorkTripState state) {
    if (!_hasBookingVehicle()) return;
    final matched = state.selfVehicleList.firstWhere(
      (v) => v.id == _bookingVehicleId,
      orElse: () => const WorkTripSelfVehicle(),
    );
    final companyNameArrives = matched.companyNameArrives;
    // Nếu tìm thấy phiếu đặt xe trong list → set selfVehicle = true
    final hasMatchedVehicle = matched.id != null && matched.id != 0;
    if (!hasMatchedVehicle &&
        (companyNameArrives == null || companyNameArrives.isEmpty)) {
      return;
    }
    setState(() {
      if (companyNameArrives != null && companyNameArrives.isNotEmpty) {
        _customerName = companyNameArrives;
        _companyName = companyNameArrives;
      }
      if (hasMatchedVehicle) {
        _selfVehicle = true;
      }
    });
  }

  /// Đồng bộ _vehicleCost từ workTripVehicles khi detail không có CostVehicle
  void _syncVehicleCost(WorkTripState state) {
    if (_hasApiVehicleCost) return;
    if (state.detailItem == null) return;

    final detail = state.detailItem!;
    final matchedVehicle = detail.vehicleId == null || detail.vehicleId == 0
        ? state.workTripVehicles.cast<WorkTripTypeVehicle?>().firstWhere(
            (vehicle) => (vehicle?.vehicleName ?? '').toLowerCase().contains(
              'ô tô công ty',
            ),
            orElse: () => null,
          )
        : state.workTripVehicles.cast<WorkTripTypeVehicle?>().firstWhere(
            (vehicle) => vehicle?.id == detail.vehicleId,
            orElse: () => null,
          );
    if (matchedVehicle != null && _vehicleName != matchedVehicle.vehicleName) {
      setState(() {
        _vehicleName = matchedVehicle.vehicleName ?? '';
      });
    }
    if (detail.vehicleId != null && detail.vehicleId != 0) {
      final matched = state.workTripVehicles
          .where((v) => v.id == detail.vehicleId)
          .toList();
      if (matched.isNotEmpty) {
        setState(() {
          _vehicleCost = matched.first.cost ?? 0;
        });
        return;
      }
    }
    // Fallback: dùng xe mặc định đầu tiên
    if (state.workTripVehicles.isNotEmpty) {
      setState(() {
        _vehicleCost = state.workTripVehicles.first.cost ?? 0;
      });
    }
  }

  Future<void> _openBookingVehicleSheet(WorkTripState state) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final items = state.selfVehicleList;
    if (items.isEmpty) {
      context.showMessage('Chưa có phiếu đặt xe', type: SnackBarType.error);
      return;
    }

    await openSelectBottomSheet<WorkTripSelfVehicle>(
      context: context,
      title: 'Chọn phiếu đặt xe',
      items: items,
      displayText: (item) => item.displayLabel ?? '',
      onSelected: (item) {
        setState(() {
          _bookingVehicleId = item.id;
          _companyName = item.companyNameArrives ?? '';
          _selfVehicle = true;
          _customerName = item.companyNameArrives ?? '';
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final form = _formKey.currentState;
          form?.fields['wtd_booking_vehicle_id']?.didChange(
            item.id.toString(),
          );
          form?.fields['wtd_self_vehicle']?.didChange(true);
          form?.fields['wtd_company_name']?.didChange(
            item.companyNameArrives ?? '',
          );
          form?.fields['wtd_customer_name']?.didChange(
            item.companyNameArrives ?? '',
          );
          // Fill project từ phiếu đặt xe
          if (item.projectId != null && item.projectId != 0) {
            _selectedProjectId = item.projectId;
            _selectedProjectText = item.projectFullName ?? '';
            form?.fields['wtd_project_id']?.didChange(
              item.projectId.toString(),
            );
            form?.fields['wtd_project_text']?.didChange(
              item.projectFullName ?? '',
            );
          }
        });
      },
    );
  }

  void _clearBookingVehicle() {
    final vehicles = bloc.state.workTripVehicles;
    setState(() {
      _bookingVehicleId = null;
      _customerName = '';
      _companyName = '';
      _selfVehicle = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final form = _formKey.currentState;
      form?.fields['wtd_booking_vehicle_id']?.didChange('');
      form?.fields['wtd_self_vehicle']?.didChange(false);
      form?.fields['wtd_customer_name']?.didChange('');
      form?.fields['wtd_company_name']?.didChange('');
      // Chỉ khôi phục giá xe mặc định nếu API không trả CostVehicle.
      if (!_hasApiVehicleCost && vehicles.isNotEmpty) {
        final defaultVehicle = vehicles.first;
        setState(() {
          _vehicleCost = defaultVehicle.cost ?? 0;
        });
      }
    });
  }

  String _dinnerLabel(int overnightType) {
    try {
      return kDinnerAllowanceOptions
          .firstWhere((o) => o.value == overnightType)
          .label;
    } catch (_) {
      return 'Không có';
    }
  }

  // ── Bottom sheets ──────────────────────────────────────────────────────────

  Future<void> _openApproverSheet() async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;
    await openSelectBottomSheet<ApproverItem>(
      context: context,
      title: 'Chọn người duyệt',
      items: bloc.state.approvers,
      displayText: (a) => '${a.code ?? ''} - ${a.fullName ?? ''}'.trim(),
      onSelected: (a) {
        final id = approvedWorkTripPayloadValue(a);
        final label = '${a.code ?? ''} - ${a.fullName ?? ''}'.trim();
        form.fields['wtd_approver_id']?.didChange(id.toString());
        form.fields['wtd_approver_text']?.didChange(label);
        setState(() {});
      },
    );
  }

  Future<void> _openTypeSheet() async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;
    await openSelectBottomSheet<WorkTripTypeItem>(
      context: context,
      title: 'Chọn loại công tác',
      items: bloc.state.workTripTypes,
      displayText: (t) => t.typeName ?? '',
      onSelected: (t) {
        setState(() {
          _selectedTypeId = t.id;
          _selectedTypeName = t.typeName ?? '';
          _selectedTypeCost = t.cost ?? 0;
        });
        form.fields['wtd_type_id']?.didChange(t.id.toString());
        form.fields['wtd_type_text']?.didChange(t.typeName ?? '');
      },
    );
  }

  Future<void> _openProjectSheet() async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;
    if (form == null) return;
    await openSelectBottomSheet<WorkTripProject>(
      context: context,
      title: 'Chọn dự án',
      itemsStream: projectItemsStream(
        bloc,
        selectItems: (state) => state.workTripProjects,
      ),
      displayText: (p) =>
          '${p.projectCode ?? ''} - ${p.projectName ?? ''}'.trim(),
      onSelected: (p) {
        final text = '${p.projectCode ?? ''} - ${p.projectName ?? ''}'.trim();
        setState(() {
          _selectedProjectId = p.id;
          _selectedProjectText = text;
        });
        form.fields['wtd_project_id']?.didChange(p.id.toString());
        form.fields['wtd_project_text']?.didChange(text);
      },
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  bool _getIsProblem() {
    final v = _formKey.currentState?.fields['wtd_is_problem']?.value as bool?;
    return v ?? false;
  }

  List<PlatformFile> _getAttachedFiles() {
    final v = _formKey.currentState?.fields['wtd_attachment']?.value;
    if (v is List<PlatformFile>) return v;
    return [];
  }

  void _onSave(WorkTripDetailItem detail) {
    FocusScope.of(context).unfocus();
    final formState = _formKey.currentState;
    if (formState == null) return;
    if (!formState.validate()) {
      if (!_autoValidate) setState(() => _autoValidate = true);
      FormHelper.focusFirstError(formState: formState);
      return;
    }
    formState.save();
    final v = formState.value;

    final approverId =
        int.tryParse('${v['wtd_approver_id'] ?? ''}'.trim()) ?? 0;
    final dateRegister = v['wtd_date_register'] as DateTime;
    final location = '${v['wtd_location'] ?? ''}'.trim();
    final notCheckIn = (v['wtd_not_check_in'] as bool?) ?? true;
    final isProblem = (v['wtd_is_problem'] as bool?) ?? false;
    final reason = '${v['wtd_reason'] ?? ''}'.trim();
    final note = '${v['wtd_note'] ?? ''}'.trim();

    final attachedFiles = _getAttachedFiles();
    Map<String, String?>? fileInfo;
    if (attachedFiles.isNotEmpty) {
      final f = attachedFiles.first;
      fileInfo = {'fileName': f.name, 'originPath': f.path};
    }

    bloc.add(
      WorkTripEvent.editSubmit(
        id: detail.id,
        data: WorkTripSubmitData(
          approvedId: approverId,
          dayBussiness: dateRegister,
          isProblem: isProblem,
          typeBusiness: _selectedTypeId!,
          location: location,
          projectId: _selectedProjectId,
          costBussiness: _selectedTypeCost,
          costVehicleOverride: detail.costVehicle ?? 0,
          notCheckIn: notCheckIn,
          workEarly: _workEarly,
          overnightType: _overnightType,
          reason: reason,
          note: note,
          fileInfo: fileInfo,
          bookingVehicleId: _bookingVehicleId,
          customerName: _customerName,
          companyName: _companyName,
          selfVehicle: _selfVehicle,
        ),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget renderUI(BuildContext context) {
    return BlocListener<WorkTripBloc, WorkTripState>(
      listenWhen: (p, c) =>
          p.editSuccess != c.editSuccess ||
          p.message != c.message ||
          p.status != c.status ||
          (p.detailItem == null && c.detailItem != null) ||
          (p.selfVehicleList != c.selfVehicleList && _detailApplied) ||
          (p.workTripVehicles != c.workTripVehicles &&
              _detailApplied &&
              _effectiveVehicleCost == 0),
      listener: (context, state) {
        if (state.status == BaseStateStatus.failed &&
            (state.message ?? '').isNotEmpty) {
          context.showMessage(state.message!, type: SnackBarType.error);
        }
        if (state.editSuccess && (state.message ?? '').isNotEmpty) {
          context.showMessage(state.message!, type: SnackBarType.success);
        }
        if (state.editSuccess) {
          bloc.add(const WorkTripEvent.clearSubmitState());
          GoRouter.of(context).pop(true);
        }
        if (state.detailItem != null) {
          _applyDetail(state.detailItem!, state);
        }
        // Sau khi detail đã apply: nếu selfVehicleList vừa tải xong,
        // re-sync customer/company/phiếu đặt xe từ danh sách mới nhất.
        if (_detailApplied) {
          _syncBookingVehicleFields(state);
        }
        // Nếu workTripVehicles vừa được populate và _effectiveVehicleCost vẫn = 0, re-sync
        if (_detailApplied &&
            _effectiveVehicleCost == 0 &&
            state.workTripVehicles.isNotEmpty) {
          _syncVehicleCost(state);
        }
      },
      child: BlocBuilder<WorkTripBloc, WorkTripState>(
        builder: (context, state) {
          final detail = state.detailItem;
          final isLoading = state.isFetchingDetail || detail == null;

          return Stack(
            children: [
              BaseScaffold(
                appBar: AppBarCommon(
                  title: const Text('Chi tiết đơn công tác'),
                ),
                body: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                        padding: const EdgeInsets.all(12),
                        child: FormBuilder(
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
                                      _buildCard1(state, detail),
                                      const SizedBox(height: 8),
                                      _buildCard2(state, detail),
                                      const SizedBox(height: 12),
                                    ],
                                  ),
                                ),
                              ),
                              FormActions(
                                mode: FormActionMode.edit,
                                saveEnabled: true,
                                onCancel: () => GoRouter.of(context).pop(),
                                onSave: () => _onSave(detail),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),

              // Loading overlay khi đang cập nhật
              BlocBuilder<WorkTripBloc, WorkTripState>(
                buildWhen: (p, c) => p.isEditing != c.isEditing,
                builder: (context, state) {
                  if (!state.isEditing) return const SizedBox.shrink();
                  return Positioned.fill(
                    child: AbsorbPointer(
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.45),
                        alignment: Alignment.center,
                        child: Lottie.asset(
                          'assets/lotties/Loading.json',
                          width: 220,
                          height: 220,
                          repeat: true,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  // ── Card 1 ─────────────────────────────────────────────────────────────────

  Widget _buildCard1(WorkTripState state, WorkTripDetailItem detail) {
    final approverName = _approverName(state, detail.approvedId);
    final approverIdStr = detail.approvedId?.toString() ?? '';

    return FormCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          // Ngày đăng ký
          FormDateTimePicker(
            nameForm: 'wtd_date_register',
            nameTimePicker: 'wtd_date_register_inner',
            label: 'Ngày đăng ký',
            icon: Icons.date_range_outlined,
            inputType: InputType.date,
            format: DateFormat('dd/MM/yyyy'),
            initialValue: detail.dayBussiness,
            initialDate: detail.dayBussiness,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            validator: (v) {
              if (v == null) return 'Vui lòng chọn ngày đăng ký';
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Người duyệt
          FormBuilderField<String>(
            name: 'wtd_approver_id',
            initialValue: approverIdStr,
            autovalidateMode: AutovalidateMode.disabled,
            builder: (_) => const SizedBox.shrink(),
          ),
          FormInputField(
            readOnly: true,
            nameForm: 'wtd_approver_text',
            nameTextField: 'wtd_approver_text_tf',
            label: 'Người duyệt',
            icon: Icons.person_outlined,
            initialValue: approverName,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            onTap: state.status == BaseStateStatus.loading
                ? null
                : _openApproverSheet,
            validator: (v) {
              if (v == null || v.isEmpty) return 'Vui lòng chọn người duyệt';
              return null;
            },
          ),
          const SizedBox(height: 8),

          // Đăng ký bổ sung
          FormCheckbox(
            name: 'wtd_is_problem',
            initialValue: detail.isProblem ?? false,
            title: const Text(
              'Đăng ký bổ sung',
              style: TextStyle(fontSize: 14),
            ),
            onChanged: (value) {
              if (value == true && !state.isSupplementaryRegistrationOpen) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  _formKey.currentState?.fields['wtd_is_problem']?.didChange(
                    false,
                  );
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
          const SizedBox(height: 8),
          FormFilePicker(
            name: 'wtd_attachment',
            label: 'File đính kèm${_getIsProblem() ? ' (bắt buộc)' : ''}',
            icon: Icons.attach_file_outlined,
            allowMultiple: true,
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }

  // ── Card 2 ─────────────────────────────────────────────────────────────────

  Widget _buildCard2(WorkTripState state, WorkTripDetailItem detail) {
    return FormCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          // Phiếu đặt xe / Tên khách hàng / Tên công ty — chỉ hiển thị với phòng ban Sale
          if (_isSaleDepartment(state)) ...[
            // Phiếu đặt xe (disable nếu không có danh sách xe, cho chọn nếu có)
            // Khi đã chọn → thêm nút X để xoá.
            // Bắt buộc khi API đã trả về danh sách phiếu đặt xe.
            FormBuilderField<String>(
              name: 'wtd_booking_vehicle_id',
              initialValue: _hasBookingVehicle()
                  ? _bookingVehicleId.toString()
                  : '',
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (v) {
                if (state.selfVehicleList.isNotEmpty &&
                    (v == null || v.trim().isEmpty)) {
                  return 'Vui lòng chọn phiếu đặt xe';
                }
                return null;
              },
              builder: (field) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: state.selfVehicleList.isEmpty
                                ? null
                                : () => _openBookingVehicleSheet(state),
                            child: AbsorbPointer(
                              absorbing: state.selfVehicleList.isEmpty,
                              child: _ReadonlyTextField(
                                icon: Icons.confirmation_number_outlined,
                                label: 'Phiếu đặt xe',
                                value: _hasBookingVehicle()
                                    ? _bookingVehicleLabel(state)
                                    : '',
                                hint: state.selfVehicleList.isEmpty
                                    ? 'Không có danh sách đặt xe'
                                    : 'Chọn phiếu đặt xe',
                                showArrow: state.selfVehicleList.isNotEmpty,
                                isRequired: state.selfVehicleList.isNotEmpty,
                                hasError: field.hasError,
                              ),
                            ),
                          ),
                        ),
                        if (_hasBookingVehicle()) ...[
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: _clearBookingVehicle,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                size: 18,
                                color: Colors.red.shade400,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (field.hasError && field.errorText != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 4),
                        child: Text(
                          field.errorText!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),

            // Tên khách hàng (isRequired, readonly, pre-filled)
            FormInputField(
              nameForm: 'wtd_customer_name',
              nameTextField: 'wtd_customer_name_tf',
              label: 'Tên khách hàng',
              icon: Icons.person_outline,
              initialValue: _customerName,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              isRequired: true,
              onChanged: (value) {
                _customerName = value ?? '';
              },
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Vui lòng nhập tên khách hàng';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            // Tên công ty (isRequired, readonly, pre-filled)
            FormInputField(
              nameForm: 'wtd_company_name',
              nameTextField: 'wtd_company_name_tf',
              label: 'Tên công ty',
              icon: Icons.business_outlined,
              initialValue: _companyName,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              isRequired: true,
              onChanged: (value) {
                _companyName = value ?? '';
              },
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Vui lòng nhập tên công ty';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
          ],

          // Dự án
          FormBuilderField<String>(
            name: 'wtd_project_id',
            initialValue: detail.projectId?.toString() ?? '',
            autovalidateMode: AutovalidateMode.disabled,
            builder: (_) => const SizedBox.shrink(),
          ),
          FormInputField(
            readOnly: true,
            nameForm: 'wtd_project_text',
            nameTextField: 'wtd_project_text_tf',
            label: 'Dự án',
            icon: Icons.work_outline,
            initialValue: _selectedProjectText,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            onTap: _openProjectSheet,
            validator: (v) {
              if (v == null || v.isEmpty) return 'Vui lòng chọn dự án';
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Lý do công tác
          FormInputField(
            nameForm: 'wtd_reason',
            nameTextField: 'wtd_reason_tf',
            label: 'Lý do công tác',
            icon: Icons.note_alt_outlined,
            initialValue: detail.reason ?? '',
            autoExpand: true,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Vui lòng nhập lý do công tác';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          // Địa điểm
          FormInputField(
            nameForm: 'wtd_location',
            nameTextField: 'wtd_location_tf',
            label: 'Địa điểm',
            icon: Icons.location_on_outlined,
            initialValue: detail.location ?? '',
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            validator: (v) {
              if (v == null || v.isEmpty) return 'Vui lòng nhập địa điểm';
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Loại công tác
          FormBuilderField<String>(
            name: 'wtd_type_id',
            initialValue: _selectedTypeId?.toString() ?? '',
            autovalidateMode: AutovalidateMode.disabled,
            builder: (_) => const SizedBox.shrink(),
          ),
          FormInputField(
            readOnly: true,
            nameForm: 'wtd_type_text',
            nameTextField: 'wtd_type_text_tf',
            label: 'Loại công tác',
            icon: Icons.category_outlined,
            initialValue: _selectedTypeName,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            isRequired: true,
            onTap: _openTypeSheet,
            validator: (v) {
              if (v == null || v.isEmpty) return 'Vui lòng chọn loại công tác';
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Phí công tác (readonly, reactive)
          _ReadonlyMoneyField(
            icon: Icons.monetization_on_outlined,
            label: 'Phí công tác',
            value: _selectedTypeCost,
          ),
          const SizedBox(height: 12),

          // Checkbox "Chủ động phương tiện"
          // - Có phiếu đặt xe → disabled (chỉ đọc)
          // - Không có phiếu đặt xe → cho phép chỉnh sửa
          if (_isSaleDepartment(state)) ...[
            FormCheckbox(
              name: 'wtd_self_vehicle',
              initialValue: _selfVehicle,
              enabled: !_hasBookingVehicle(),
              title: const Text(
                'Chủ động phương tiện',
                style: TextStyle(fontSize: 14),
              ),
              onChanged: (value) {
                setState(() => _selfVehicle = value ?? false);
              },
            ),
            const SizedBox(height: 12),
          ],

          // Phương tiện (readonly)
          _ReadonlyTextField(
            icon: Icons.directions_car_outlined,
            label: 'Phương tiện',
            value: _hasBookingVehicle() || _selfVehicle
                ? 'Chủ động phương tiện'
                : _vehicleName,
            hint: 'Không có phương tiện',
          ),
          const SizedBox(height: 12),

          // Phí phương tiện (readonly)
          _ReadonlyMoneyField(
            icon: Icons.directions_car_outlined,
            label: 'Phí phương tiện',
            value: _effectiveVehicleCost,
          ),
          const SizedBox(height: 8),

          // Không chấm công tại VP
          FormCheckbox(
            name: 'wtd_not_check_in',
            initialValue: detail.notChekIn ?? true,
            title: const Text(
              'Không chấm công tại VP',
              style: TextStyle(fontSize: 14),
            ),
          ),

          // Xuất phát trước 7h15 + phí
          Row(
            children: [
              Expanded(
                child: FormCheckbox(
                  name: 'wtd_work_early',
                  initialValue: detail.workEarly ?? false,
                  title: const Text(
                    'Xuất phát trước 07h15',
                    style: TextStyle(fontSize: 13),
                  ),
                  onChanged: (v) => setState(() => _workEarly = v ?? false),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ReadonlyMoneyField(
                  icon: Icons.alarm_outlined,
                  label: 'Bổ sung',
                  value: _earlyDepartFee,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Phụ cấp ăn tối
          _buildChoiceGroup<int>(
            context: context,
            name: 'wtd_overnight_type',
            label: 'Phụ cấp ăn tối',
            icon: Icons.restaurant_outlined,
            options: kDinnerAllowanceOptions
                .map((o) => _ChoiceOption<int>(value: o.value, label: o.label))
                .toList(),
            initialValue: _overnightType,
            onChanged: (val) {
              if (val == null) return;
              final opt = kDinnerAllowanceOptions.firstWhere(
                (o) => o.value == val,
              );
              setState(() {
                _overnightType = val;
                _overnightLabel = opt.label;
              });
              _formKey.currentState?.fields['wtd_overnight_text']?.didChange(
                opt.label,
              );
            },
          ),
          FormBuilderField<String>(
            name: 'wtd_overnight_text',
            initialValue: _overnightLabel,
            builder: (_) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),

          // Tổng chi phí
          _TotalCostRow(total: _totalCost),
          const SizedBox(height: 12),

          // Ghi chú
          FormInputField(
            nameForm: 'wtd_note',
            nameTextField: 'wtd_note_tf',
            label: 'Ghi chú',
            icon: Icons.edit_note_outlined,
            initialValue: detail.note ?? '',
            textInputAction: TextInputAction.newline,
            autoExpand: true,
            autovalidateMode: AutovalidateMode.disabled,
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceGroup<T>({
    required BuildContext context,
    required String name,
    required String label,
    required IconData icon,
    required List<_ChoiceOption<T>> options,
    T? initialValue,
    bool enabled = true,
    void Function(T? value)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.primaryERP),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.neutralText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        FormBuilderField<T>(
          name: name,
          initialValue: initialValue,
          enabled: enabled,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (FormFieldState<T?> field) {
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options.map((option) {
                final isSelected = field.value == option.value;
                final primaryColor =
                    option.selectedColor ?? AppColors.primaryERP;

                return GestureDetector(
                  onTap: enabled
                      ? () {
                          field.didChange(option.value);
                          onChanged?.call(option.value);
                        }
                      : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? primaryColor.withValues(alpha: 0.1)
                          : AppColors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? primaryColor
                            : AppColors.black.withValues(alpha: 0.1),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      option.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: isSelected
                            ? primaryColor
                            : AppColors.textSecondaryColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _ChoiceOption<T> {
  final T value;
  final String label;
  final Color? selectedColor;

  _ChoiceOption({required this.value, required this.label, this.selectedColor});
}

// ── Helper widgets (identical to add screen) ───────────────────────────────────

class _ReadonlyMoneyField extends StatelessWidget {
  const _ReadonlyMoneyField({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                Text(
                  '${value.toInt().formatVND} đ',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadonlyTextField extends StatelessWidget {
  const _ReadonlyTextField({
    required this.icon,
    required this.label,
    required this.value,
    this.hint,
    this.showArrow = true,
    this.isRequired = false,
    this.hasError = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? hint;
  final bool showArrow;

  /// Hiển thị dấu * bắt buộc cạnh label.
  final bool isRequired;

  /// Đổi viền sang màu lỗi khi field không hợp lệ.
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: hasError ? Colors.redAccent : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: hasError ? Colors.redAccent : Colors.grey.shade600,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: label,
                    children: isRequired
                        ? const [
                            TextSpan(
                              text: ' *',
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ]
                        : null,
                  ),
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                Text(
                  hasValue ? value : (hint ?? ''),
                  style: TextStyle(
                    fontSize: 14,
                    color: hasValue ? Colors.black87 : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (showArrow)
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.grey.shade400,
            ),
        ],
      ),
    );
  }
}

class _TotalCostRow extends StatelessWidget {
  const _TotalCostRow({required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primaryERP.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryERP.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.calculate_outlined, size: 16, color: AppColors.primaryERP),
          const SizedBox(width: 6),
          Text(
            'Tổng chi phí: ',
            style: TextStyle(fontSize: 13, color: AppColors.primaryERP),
          ),
          Text(
            '${total.toInt().formatVND} đ',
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
