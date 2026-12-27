import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/enums/index.dart';
import 'package:rtc_erp/common/helpers/index.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/common/widgets/form/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';

import '../bloc/inventory_check_bloc.dart';
import '../widgets/inventory_check_form.dart';

/// Màn tạo mới đợt kiểm kê kho.
///
/// Mã đợt được sinh tự động từ API `generate-code` theo ngày kiểm kê đang
/// chọn; danh sách nhân viên kiểm kê lấy từ API `get-employees`.
///
/// Khi mở từ một khu vực (Hà Nội / Hồ Chí Minh / Bắc Ninh), kho kiểm kê được
/// tự map theo khu vực đó và nhóm sản phẩm của kho được tải sẵn.
class InventoryCheckSaleAddScreen extends StatefulWidget {
  const InventoryCheckSaleAddScreen({super.key, this.areaId});

  /// `areaId` của khu vực đang chọn (vd. `warehouse_area:ha_noi`).
  ///
  /// Null = mở từ ngoài khu vực → người dùng tự chọn kho.
  final String? areaId;

  @override
  State<InventoryCheckSaleAddScreen> createState() =>
      _InventoryCheckSaleAddScreenState();
}

class _InventoryCheckSaleAddScreenState
    extends
        BaseState<
          InventoryCheckSaleAddScreen,
          InventoryCheckSaleEvent,
          InventoryCheckSaleState,
          InventoryCheckSaleBloc
        > {
  final _formKey = GlobalKey<FormBuilderState>();

  /// Controller của ô mã đợt — nhận giá trị sinh từ API `generate-code`.
  final _codeController = TextEditingController();

  /// Controller của ô người kiểm kê — nhận tên NV được chọn trong sheet.
  final _employeeController = TextEditingController();

  /// Controller của ô kho kiểm kê — nhận tên kho được chọn trong sheet.
  final _warehouseController = TextEditingController();

  /// Controller của ô nhóm sản phẩm — nhận tên nhóm được chọn trong sheet.
  final _productGroupController = TextEditingController();

  /// Ngày kiểm kê đang chọn — dùng để sinh mã đợt.
  late DateTime _dateCount;

  /// Tên đợt kiểm kê mặc định, cố định theo ngày mở form.
  ///
  /// Không có tiền tố "Đợt kiểm kê" (vd. `Ngày 18/12/2026`).
  late final String _defaultName;

  /// Nhân viên kiểm kê đang chọn (null = chưa chọn).
  InventoryCheckSaleEmployee? _selectedEmployee;

  /// Kho kiểm kê đang chọn (null = chưa chọn).
  InventoryCheckSaleWarehouse? _selectedWarehouse;

  /// Nhóm sản phẩm đang chọn (null = kiểm kê toàn kho).
  InventoryCheckSaleProductGroup? _selectedProductGroup;

  /// Đã tự map kho theo khu vực hay chưa.
  ///
  /// Chỉ map 1 lần khi mở màn: danh sách kho về sau (hoặc người dùng đổi kho)
  /// không được ghi đè lựa chọn của người dùng.
  bool _areaWarehouseApplied = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dateCount = DateTime(now.year, now.month, now.day);
    _defaultName = 'Ngày ${DateFormat('dd/MM/yyyy').format(_dateCount)}';

    bloc.add(const InventoryCheckSaleEvent.fetchEmployees());
    bloc.add(const InventoryCheckSaleEvent.fetchWarehouses());
    bloc.add(InventoryCheckSaleEvent.generateCode(_dateCount));
    // Tự map kho theo khu vực đang mở (vd. Hà Nội → kho HN) rồi tải luôn
    // nhóm sản phẩm của kho đó.
    _applyAreaWarehouse();
  }

  /// Map `areaId` của khu vực sang mã kho tương ứng.
  ///
  /// - Hà Nội → `HN`, Hồ Chí Minh → `HCM`, Bắc Ninh → `BN`.
  ///
  /// Trả về null khi không mở từ khu vực nào (giữ nguyên hành vi chọn tay).
  static String? _areaIdToWarehouseCode(String? areaId) {
    switch (areaId) {
      case 'warehouse_area:ha_noi':
        return 'HN';
      case 'warehouse_area:ho_chi_minh':
        return 'HCM';
      case 'warehouse_area:bac_ninh':
        return 'BN';
      default:
        return null;
    }
  }

  /// Tự chọn kho theo khu vực và tải sẵn nhóm sản phẩm của kho.
  ///
  /// Chạy 1 lần khi mở màn (xem [_areaWarehouseApplied]): chờ danh sách kho
  /// từ API rồi khớp theo `WarehouseCode`, không ghi đè lựa chọn sau đó của
  /// người dùng.
  Future<void> _applyAreaWarehouse() async {
    final code = _areaIdToWarehouseCode(widget.areaId);
    if (code == null || _areaWarehouseApplied) return;

    final warehouses = await bloc.loadWarehouses();
    if (!mounted) return;

    InventoryCheckSaleWarehouse? matched;
    for (final warehouse in warehouses) {
      if ((warehouse.warehouseCode ?? '').trim().toUpperCase() == code) {
        matched = warehouse;
        break;
      }
    }
    if (matched == null) return;

    _areaWarehouseApplied = true;
    _selectWarehouse(matched);

    // Tải sẵn nhóm sản phẩm của kho để mở sheet là có dữ liệu ngay; kho chỉ
    // có 1 nhóm thì chọn luôn cho khỏi phải bấm thêm.
    final groups = await bloc.loadProductGroups(matched.id);
    if (!mounted || groups.isEmpty) return;
    if (groups.length == 1) _selectProductGroup(groups.first);
  }

  @override
  void dispose() {
    _codeController.dispose();
    _employeeController.dispose();
    _warehouseController.dispose();
    _productGroupController.dispose();
    super.dispose();
  }

  @override
  bool listenWhen(
    InventoryCheckSaleState previous,
    InventoryCheckSaleState current,
  ) {
    return previous.generatedCode != current.generatedCode ||
        previous.saveSuccess != current.saveSuccess ||
        previous.message != current.message;
  }

  @override
  void listener(BuildContext context, InventoryCheckSaleState state) {
    // Mã đợt sinh từ API → đồng bộ vào field để validate/lấy giá trị.
    _syncCodeField(state.generatedCode);

    if (state.saveSuccess) {
      context.showMessage(
        'Lưu đợt kiểm kê thành công',
        type: SnackBarType.success,
      );
      context.pop(true);
      return;
    }

    if (state.status == BaseStateStatus.failed &&
        (state.message ?? '').isNotEmpty) {
      context.showMessage(state.message!, type: SnackBarType.error);
    }
  }

  /// Đồng bộ mã đợt sinh từ API vào ô nhập (read-only) và field của form.
  ///
  /// Field có thể chưa mount khi API trả về → thử lại ở frame kế tiếp.
  void _syncCodeField(String? code) {
    if (code == null || code.isEmpty) return;

    if (_codeController.text != code) {
      _codeController.text = code;
    }

    final codeField = _formKey.currentState?.fields['inventory_check_code'];
    if (codeField == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final field = _formKey.currentState?.fields['inventory_check_code'];
        if (field?.value != code) {
          field?.didChange(code);
        }
      });
      return;
    }
    if (codeField.value != code) {
      codeField.didChange(code);
    }
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        title: const Text('Tạo đợt kiểm kê'),
        onBackTap: () => context.pop(),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
                  bloc: bloc,
                  buildWhen: (prev, curr) =>
                      prev.isGeneratingCode != curr.isGeneratingCode,
                  builder: (context, state) {
                    return InventoryCheckSaleForm(
                      formKey: _formKey,
                      codeController: _codeController,
                      employeeController: _employeeController,
                      productGroupController: _productGroupController,
                      name: _defaultName,
                      dateCount: _dateCount,
                      warehouseController: _warehouseController,
                      employeeId: _selectedEmployee?.id,
                      isComplete: false,
                      note: '',
                      isGeneratingCode: state.isGeneratingCode,
                      onDateChanged: (value) {
                        _dateCount = value;
                        // Đổi ngày → sinh lại mã đợt theo ngày mới.
                        bloc.add(InventoryCheckSaleEvent.generateCode(value));
                      },
                      onTapWarehouse: _openWarehouseSheet,
                      onTapEmployee: _openEmployeeSheet,
                      onTapProductGroup: _openProductGroupSheet,
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
              bloc: bloc,
              buildWhen: (prev, curr) => prev.isSaving != curr.isSaving,
              builder: (context, state) {
                return FormActions(
                  mode: FormActionMode.add,
                  submitText: state.isSaving ? 'Đang lưu...' : 'Lưu',
                  submitEnabled: !state.isSaving,
                  onSubmit: state.isSaving ? null : _onSubmit,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Mở sheet chọn nhân viên kiểm kê rồi đồng bộ giá trị vào form.
  Future<void> _openEmployeeSheet() async {
    final employees = bloc.state.employees;
    if (employees.isEmpty) {
      context.showMessage(
        'Chưa có danh sách nhân viên kiểm kê',
        type: SnackBarType.error,
      );
      return;
    }

    await openSelectBottomSheet<InventoryCheckSaleEmployee>(
      context: context,
      title: 'Chọn người kiểm kê',
      items: employees,
      hintText: 'Tìm theo tên hoặc mã NV...',
      displayText: (item) =>
          '${item.code ?? ''} - ${item.fullName ?? ''}'.trim(),
      onSelected: (item) {
        setState(() => _selectedEmployee = item);
        final name = (item.fullName ?? '').trim();
        if (_employeeController.text != name) {
          _employeeController.text = name;
        }
        _formKey.currentState?.fields['inventory_check_employee']?.didChange(
          name,
        );
      },
    );
  }

  /// Mở sheet chọn kho kiểm kê rồi đồng bộ giá trị vào form.
  ///
  /// Danh sách kho có thể chưa tải xong (hoặc lần tải trước bị lỗi) tại thời
  /// điểm người dùng chạm vào ô → chờ API kèm loading thay vì báo lỗi ngay.
  Future<void> _openWarehouseSheet() async {
    final warehouses = bloc.state.warehouses.isEmpty
        ? await _waitWarehouses()
        : bloc.state.warehouses;
    if (!mounted) return;
    if (warehouses.isEmpty) {
      context.showMessage(
        'Không tải được danh sách kho kiểm kê',
        type: SnackBarType.error,
      );
      return;
    }

    await openSelectBottomSheet<InventoryCheckSaleWarehouse>(
      context: context,
      title: 'Chọn kho kiểm kê',
      items: warehouses,
      hintText: 'Tìm theo mã hoặc tên kho...',
      displayText: (item) {
        final code = (item.warehouseCode ?? '').trim();
        final name = (item.warehouseName ?? '').trim();
        if (code.isEmpty) return name;
        return name.isEmpty ? code : '$code - $name';
      },
      onSelected: _selectWarehouse,
    );
  }

  /// Gán kho kiểm kê vào state + các ô hiển thị, bỏ chọn nhóm sản phẩm cũ.
  ///
  /// Dùng chung cho chọn tay trong sheet và tự map theo khu vực.
  void _selectWarehouse(InventoryCheckSaleWarehouse item) {
    if (!mounted) return;
    setState(() {
      _selectedWarehouse = item;
      // Nhóm sản phẩm thuộc kho cũ → bỏ chọn để người dùng chọn lại.
      _selectedProductGroup = null;
      _productGroupController.clear();
    });
    final name = (item.warehouseName ?? '').trim();
    if (_warehouseController.text != name) {
      _warehouseController.text = name;
    }
    _setFormField('inventory_check_warehouse', name);
    _setFormField('inventory_check_product_group', '');
  }

  /// Gán nhóm sản phẩm vào state + các ô hiển thị.
  ///
  /// Dùng chung cho chọn tay trong sheet và tự chọn khi kho chỉ có 1 nhóm.
  void _selectProductGroup(InventoryCheckSaleProductGroup item) {
    if (!mounted) return;
    setState(() => _selectedProductGroup = item);
    final name = (item.groupName ?? '').trim();
    if (_productGroupController.text != name) {
      _productGroupController.text = name;
    }
    _setFormField('inventory_check_product_group', name);
  }

  /// Gán giá trị cho field của form.
  ///
  /// Field có thể chưa mount (dữ liệu về trước frame đầu tiên, vd. tự map kho
  /// theo khu vực ở [initState]) → thử lại ở frame kế tiếp thay vì bỏ mất giá
  /// trị.
  void _setFormField(String name, String value) {
    final field = _formKey.currentState?.fields[name];
    if (field == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final late = _formKey.currentState?.fields[name];
        if (late != null && late.value != value) late.didChange(value);
      });
      return;
    }
    if (field.value != value) field.didChange(value);
  }

  /// Mở sheet chọn nhóm sản phẩm (không bắt buộc) rồi đồng bộ giá trị vào form.
  ///
  /// Danh sách nhóm lấy từ API `product-group-new` theo kho đang chọn; phải
  /// chọn kho trước vì nhóm gắn với từng kho.
  Future<void> _openProductGroupSheet() async {
    final warehouseId = _selectedWarehouse?.id;
    if (warehouseId == null) {
      context.showMessage(
        'Vui lòng chọn kho kiểm kê trước',
        type: SnackBarType.info,
      );
      return;
    }

    final groups = await bloc.loadProductGroups(warehouseId);
    if (!mounted) return;
    if (groups.isEmpty) {
      context.showMessage(
        'Kho này chưa có nhóm sản phẩm',
        type: SnackBarType.error,
      );
      return;
    }

    await openSelectBottomSheet<InventoryCheckSaleProductGroup>(
      context: context,
      title: 'Chọn nhóm sản phẩm',
      items: groups,
      hintText: 'Tìm theo mã hoặc tên nhóm...',
      displayText: (item) {
        final code = (item.groupCode ?? '').trim();
        final name = (item.groupName ?? '').trim();
        if (code.isEmpty) return name;
        return name.isEmpty ? code : '$code - $name';
      },
      onSelected: _selectProductGroup,
    );
  }

  /// Chờ bloc tải danh sách kho kiểm kê, hiển thị loading trong lúc chờ.
  ///
  /// Giữ tham chiếu tới navigator gốc để luôn đóng được loading sau khi có kết
  /// quả, kể cả khi màn hình hiện tại đã bị huỷ.
  Future<List<InventoryCheckSaleWarehouse>> _waitWarehouses() async {
    final navigator = Navigator.of(context, rootNavigator: true);
    var isDialogOpen = true;
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      ).whenComplete(() => isDialogOpen = false),
    );

    final warehouses = await bloc.loadWarehouses();

    if (isDialogOpen) navigator.pop();
    return warehouses;
  }

  /// Validate form rồi gửi payload tạo đợt kiểm kê.
  void _onSubmit() {
    FocusScope.of(context).unfocus();

    final formState = _formKey.currentState;
    if (formState == null) return;
    if (!formState.saveAndValidate()) return;

    final values = formState.value;
    final employeeId = _selectedEmployee?.id;

    if (employeeId == null) {
      context.showMessage(
        'Vui lòng chọn người kiểm kê',
        type: SnackBarType.error,
      );
      return;
    }

    final code = '${values['inventory_check_code'] ?? ''}'.trim();
    if (code.isEmpty) {
      context.showMessage(
        'Chưa sinh được mã đợt kiểm kê, vui lòng thử lại',
        type: SnackBarType.error,
      );
      return;
    }

    final name = '${values['inventory_check_name'] ?? ''}'.trim();
    final note = '${values['inventory_check_note'] ?? ''}'.trim();
    final warehouseId = _selectedWarehouse?.id;
    final isComplete = values['inventory_check_status'] as bool? ?? false;

    if (warehouseId == null) {
      context.showMessage(
        'Vui lòng chọn kho kiểm kê',
        type: SnackBarType.error,
      );
      return;
    }

    bloc.add(
      InventoryCheckSaleEvent.save(
        InventoryCountSaleSavePayload(
          code: code,
          name: name,
          warehouseId: warehouseId,
          employeeId: employeeId,
          productGroupId: _selectedProductGroup?.id,
          dateCount: _buildDateCount(),
          note: note.isEmpty ? null : note,
          isComplete: isComplete,
        ),
      ),
    );
  }

  /// `DateCount` gửi API = ngày kiểm kê đang chọn, giữ giờ hiện tại,
  /// chuyển sang UTC (server nhận chuẩn ISO `...Z`).
  String _buildDateCount() {
    final now = DateTime.now();
    return DateTime(
      _dateCount.year,
      _dateCount.month,
      _dateCount.day,
      now.hour,
      now.minute,
      now.second,
      now.millisecond,
    ).toUtc().toIso8601String();
  }
}
