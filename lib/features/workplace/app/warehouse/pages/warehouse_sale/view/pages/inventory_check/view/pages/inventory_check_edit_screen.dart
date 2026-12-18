import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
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

/// Màn chỉnh sửa đợt kiểm kê kho.
///
/// Giao diện và flow giống màn tạo mới, khác ở chỗ: dữ liệu được fill sẵn
/// từ API `get-by-id` và payload gửi lên kèm `ID` của phiếu cần sửa.
class InventoryCheckSaleEditScreen extends StatefulWidget {
  const InventoryCheckSaleEditScreen({super.key, required this.id});

  /// Id của đợt kiểm kê cần chỉnh sửa.
  final int id;

  @override
  State<InventoryCheckSaleEditScreen> createState() =>
      _InventoryCheckSaleEditScreenState();
}

class _InventoryCheckSaleEditScreenState
    extends
        BaseState<
          InventoryCheckSaleEditScreen,
          InventoryCheckSaleEvent,
          InventoryCheckSaleState,
          InventoryCheckSaleBloc
        > {
  final _formKey = GlobalKey<FormBuilderState>();

  /// Controller của ô mã đợt — nhận mã đợt đã có của phiếu.
  final _codeController = TextEditingController();

  /// Controller của ô người kiểm kê — nhận tên NV được chọn trong sheet.
  final _employeeController = TextEditingController();

  /// Controller của ô kho kiểm kê — nhận tên kho được chọn trong sheet.
  final _warehouseController = TextEditingController();

  /// Controller của ô nhóm sản phẩm — nhận tên nhóm được chọn trong sheet.
  final _productGroupController = TextEditingController();

  /// Ngày kiểm kê đang chọn.
  late DateTime _dateCount;

  /// Tên đợt kiểm kê fill từ API.
  late String _name;

  /// Ghi chú fill từ API.
  late String _note;

  /// Id kho kiểm kê fill từ API.
  int? _warehouseId;

  /// Kho kiểm kê đang chọn (để lấy id khi submit).
  InventoryCheckSaleWarehouse? _selectedWarehouse;

  /// Id nhóm sản phẩm fill từ API (null = kiểm kê toàn kho).
  int? _productGroupId;

  /// Id nhân viên kiểm kê fill từ API.
  int? _employeeId;

  /// Trạng thái hoàn thành fill từ API.
  late bool _isComplete;

  /// Đã fill form từ chi tiết phiếu hay chưa.
  bool _filled = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dateCount = DateTime(now.year, now.month, now.day);
    _name = '';
    _note = '';
    _warehouseId = null;
    _isComplete = false;

    bloc.add(InventoryCheckSaleEvent.getById(widget.id));
    bloc.add(const InventoryCheckSaleEvent.fetchEmployees());
    bloc.add(const InventoryCheckSaleEvent.fetchWarehouses());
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
    return previous.detail != current.detail ||
        previous.employees != current.employees ||
        previous.warehouses != current.warehouses ||
        previous.saveSuccess != current.saveSuccess ||
        previous.message != current.message;
  }

  @override
  void listener(BuildContext context, InventoryCheckSaleState state) {
    // Fill form lần đầu khi chi tiết phiếu về.
    final detail = state.detail;
    if (detail != null && !_filled) {
      _filled = true;
      _codeController.text = (detail.code ?? '').trim();
      _name = (detail.name ?? '').trim();
      _note = (detail.note ?? '').trim();
      _warehouseId = detail.warehouseId;
      _employeeId = detail.employeeId;
      _productGroupId = detail.productGroupId;
      _isComplete = detail.isComplete ?? false;
      _dateCount = _parseDate(detail.dateCount);
      _syncEmployeeName(state.employees);
      _syncWarehouseName(state.warehouses);
      unawaited(_syncProductGroupName());
      if (mounted) setState(() {});
    } else {
      // Danh sách nhân viên / kho về sau → bổ sung tên vào ô (no-op nếu đã đủ).
      _syncEmployeeName(state.employees);
      _syncWarehouseName(state.warehouses);
      unawaited(_syncProductGroupName());
    }

    if (state.saveSuccess) {
      context.showMessage(
        'Cập nhật đợt kiểm kê thành công',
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

  /// Đồng bộ tên nhân viên kiểm kê vào ô nhập (từ danh sách NV đã tải).
  void _syncEmployeeName(List<InventoryCheckSaleEmployee> employees) {
    final id = _employeeId;
    if (id == null) return;
    for (final employee in employees) {
      if (employee.id != id) continue;
      final fullName = (employee.fullName ?? '').trim();
      if (fullName.isEmpty || _employeeController.text == fullName) return;
      _employeeController.text = fullName;
      return;
    }
  }

  /// Đồng bộ tên kho kiểm kê vào ô nhập (từ danh sách kho đã tải).
  ///
  /// Khớp theo `_warehouseId` của phiếu; nếu danh sách kho về trước cả chi
  /// tiết phiếu thì gọi lại sau khi fill xong.
  void _syncWarehouseName(List<InventoryCheckSaleWarehouse> warehouses) {
    final id = _warehouseId;
    if (id == null) return;
    for (final warehouse in warehouses) {
      if (warehouse.id != id) continue;
      _selectedWarehouse = warehouse;
      final name = (warehouse.warehouseName ?? '').trim();
      if (name.isEmpty || _warehouseController.text == name) return;
      _warehouseController.text = name;
      return;
    }
  }

  /// Đồng bộ tên nhóm sản phẩm vào ô nhập.
  ///
  /// Danh sách nhóm phải gọi API theo kho nên chạy bất đồng bộ: tải xong thì
  /// tìm đúng nhóm theo `_productGroupId` và điền tên vào ô (không ghi đè nếu
  /// người dùng đã chọn nhóm khác trong lúc chờ).
  Future<void> _syncProductGroupName() async {
    final id = _productGroupId;
    final warehouseId = _warehouseId;
    if (id == null || warehouseId == null) return;

    final groups = await bloc.loadProductGroups(warehouseId);
    if (!mounted || _productGroupId != id) return;

    for (final group in groups) {
      if (group.id != id) continue;
      final name = (group.groupName ?? '').trim();
      if (name.isEmpty) return;
      _productGroupController.text = name;
      _formKey.currentState?.fields['inventory_check_product_group']?.didChange(
        name,
      );
      return;
    }
  }

  /// Parse ngày kiểm kê từ API (`yyyy-MM-ddTHH:mm:ss`) — lấy phần ngày.
  static DateTime _parseDate(String? raw) {
    final parsed = DateTime.tryParse(raw ?? '');
    if (parsed == null) {
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day);
    }
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        title: const Text('Cập nhật đợt kiểm kê'),
        onBackTap: () => context.pop(),
      ),
      body: BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
        bloc: bloc,
        buildWhen: (prev, curr) =>
            prev.detail != curr.detail ||
            prev.isLoadingDetail != curr.isLoadingDetail,
        builder: (context, state) {
          if (state.isLoadingDetail) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.detail == null) {
            return const Center(child: Text('Không tìm thấy đợt kiểm kê'));
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    InventoryCheckSaleForm(
                      formKey: _formKey,
                      codeController: _codeController,
                      employeeController: _employeeController,
                      productGroupController: _productGroupController,
                      name: _name,
                      dateCount: _dateCount,
                      warehouseController: _warehouseController,
                      employeeId: _employeeId,
                      isComplete: _isComplete,
                      note: _note,
                      onDateChanged: (value) => _dateCount = value,
                      onTapWarehouse: _openWarehouseSheet,
                      onTapEmployee: _openEmployeeSheet,
                      onTapProductGroup: _openProductGroupSheet,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child:
                    BlocBuilder<
                      InventoryCheckSaleBloc,
                      InventoryCheckSaleState
                    >(
                      bloc: bloc,
                      buildWhen: (prev, curr) => prev.isSaving != curr.isSaving,
                      builder: (context, state) {
                        return FormActions(
                          mode: FormActionMode.edit,
                          cancelText: 'Huỷ',
                          saveText: state.isSaving ? 'Đang lưu...' : 'Cập nhật',
                          saveEnabled: !state.isSaving,
                          onCancel: () => context.pop(),
                          onSave: state.isSaving ? null : _onSubmit,
                        );
                      },
                    ),
              ),
            ],
          );
        },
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
        setState(() => _employeeId = item.id);
        final fullName = (item.fullName ?? '').trim();
        if (_employeeController.text != fullName) {
          _employeeController.text = fullName;
        }
        _formKey.currentState?.fields['inventory_check_employee']?.didChange(
          fullName,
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
      onSelected: (item) {
        setState(() {
          _selectedWarehouse = item;
          _warehouseId = item.id;
          // Nhóm sản phẩm thuộc kho cũ → bỏ chọn để người dùng chọn lại.
          _productGroupId = null;
          _productGroupController.clear();
        });
        final name = (item.warehouseName ?? '').trim();
        if (_warehouseController.text != name) {
          _warehouseController.text = name;
        }
        _formKey.currentState?.fields['inventory_check_warehouse']?.didChange(
          name,
        );
        _formKey.currentState?.fields['inventory_check_product_group']
            ?.didChange('');
      },
    );
  }

  /// Mở sheet chọn nhóm sản phẩm (không bắt buộc) rồi đồng bộ giá trị vào form.
  ///
  /// Danh sách nhóm lấy từ API `product-group-new` theo kho đang chọn; phải
  /// chọn kho trước vì nhóm gắn với từng kho.
  Future<void> _openProductGroupSheet() async {
    final warehouseId = _selectedWarehouse?.id ?? _warehouseId;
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
      onSelected: (item) {
        setState(() {
          _productGroupId = item.id;
        });
        final name = (item.groupName ?? '').trim();
        if (_productGroupController.text != name) {
          _productGroupController.text = name;
        }
        _formKey.currentState?.fields['inventory_check_product_group']
            ?.didChange(name);
      },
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

  /// Validate form rồi gửi payload cập nhật đợt kiểm kê.
  void _onSubmit() {
    FocusScope.of(context).unfocus();

    final formState = _formKey.currentState;
    if (formState == null) return;
    if (!formState.saveAndValidate()) return;

    final values = formState.value;
    final employeeId = _employeeId;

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
        'Chưa có mã đợt kiểm kê, vui lòng thử lại',
        type: SnackBarType.error,
      );
      return;
    }

    final name = '${values['inventory_check_name'] ?? ''}'.trim();
    final note = '${values['inventory_check_note'] ?? ''}'.trim();
    final warehouseId = _selectedWarehouse?.id ?? _warehouseId;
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
          id: widget.id,
          code: code,
          name: name,
          warehouseId: warehouseId,
          employeeId: employeeId,
          productGroupId: _productGroupId,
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
