import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/base/widgets/qr_barcode_scanner_page.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/services/device/pda_helper.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/common/widgets/date_range_picker.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/pages/inventory_check_sheet_screen.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_menu_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_filter_sheet.dart';
import 'package:rtc_erp/routes/route_names.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_empty_view.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';

/// Màn "Kiểm kê kho": danh sách đợt kiểm kê theo khoảng ngày, kho và nhân viên
/// kiểm kê.
class InventoryCheckSaleScreen extends StatefulWidget {
  const InventoryCheckSaleScreen({super.key, this.areaId});

  /// `areaId` của khu vực đang chọn (vd. `warehouse_area:ha_noi`).
  ///
  /// Truyền xuống màn tạo đợt để kho kiểm kê tự map theo khu vực.
  final String? areaId;

  @override
  State<InventoryCheckSaleScreen> createState() =>
      _InventoryCheckSaleScreenState();
}

class _InventoryCheckSaleScreenState
    extends
        BaseState<
          InventoryCheckSaleScreen,
          InventoryCheckSaleEvent,
          InventoryCheckSaleState,
          InventoryCheckSaleBloc
        > {
  /// Subscription nhận mã quét từ phần cứng PDA (chỉ dùng trên thiết bị PDA).
  ///
  /// Mỗi mã quét được coi như mã đợt kiểm kê: tìm đợt theo mã rồi mở thẳng màn
  /// chi tiết phiếu, giống hệt thao tác quét QR bằng camera.
  StreamSubscription<Map<String, dynamic>>? _scanSub;

  /// Thiết bị hiện tại có phải PDA hay không (null = đang kiểm tra).
  bool? _isPda;

  @override
  void initState() {
    super.initState();
    bloc.add(const InventoryCheckSaleEvent.fetch());
    bloc.add(const InventoryCheckSaleEvent.fetchEmployees());
    // Danh sách kho cho bottom sheet lọc theo kho.
    bloc.add(const InventoryCheckSaleEvent.fetchWarehouses());
    _initPdaTrigger();
  }

  /// Kiểm tra thiết bị 1 lần rồi mở nghe trigger phần cứng nếu là PDA.
  Future<void> _initPdaTrigger() async {
    final isPda = await PdaHelper.isPdaDevice();
    if (!mounted) return;
    setState(() => _isPda = isPda);
    if (isPda) _startScanListening();
  }

  @override
  void dispose() {
    _stopScanListening();
    super.dispose();
  }

  /// Bắt đầu nghe mã quét từ phần cứng PDA.
  ///
  /// Không đăng ký EventChannel trên máy thường (Android / iOS) để tránh lỗi
  /// thiếu plugin — các máy đó vẫn dùng action quét QR bằng camera.
  void _startScanListening() {
    if (_scanSub != null || _isPda != true) return;
    _scanSub = PdaHelper.scanStream.listen(_handleScanEvent);
  }

  /// Ngừng nghe trigger (khi rời màn hoặc đang mở màn chi tiết khác).
  void _stopScanListening() {
    _scanSub?.cancel();
    _scanSub = null;
  }

  /// Nhận sự kiện quét từ phần cứng PDA.
  void _handleScanEvent(Map<String, dynamic> event) {
    if (!mounted) return;

    // Sự kiện bấm nút quét native — mã quét sẽ đến ở event tiếp theo.
    if (event.containsKey('keyEvent')) return;

    final code = event['code']?.toString().trim();
    if (code == null || code.isEmpty) return;

    bloc.add(InventoryCheckSaleEvent.findCountByCode(code));
  }

  @override
  bool listenWhen(
    InventoryCheckSaleState previous,
    InventoryCheckSaleState current,
  ) {
    return previous.deleteSuccess != current.deleteSuccess ||
        previous.deleteError != current.deleteError ||
        previous.confirmCompleteSuccess != current.confirmCompleteSuccess ||
        previous.confirmCompleteError != current.confirmCompleteError ||
        previous.openedCountFromScan != current.openedCountFromScan ||
        previous.scanCountMessage != current.scanCountMessage;
  }

  @override
  void listener(BuildContext context, InventoryCheckSaleState state) {
    if (state.deleteSuccess) {
      context.showMessage(
        'Xoá đợt kiểm kê thành công',
        type: SnackBarType.success,
      );
      bloc.add(const InventoryCheckSaleEvent.fetch());
      return;
    }
    final deleteError = state.deleteError;
    if (deleteError != null && deleteError.isNotEmpty) {
      context.showMessage(deleteError, type: SnackBarType.error);
      return;
    }

    // Xác nhận hoàn thành / mở lại đợt kiểm kê thành công → tải lại danh sách.
    if (state.confirmCompleteSuccess) {
      context.showMessage(
        state.confirmCompleteMessage ?? '',
        type: SnackBarType.success,
      );
      bloc.add(const InventoryCheckSaleEvent.fetch());
      return;
    }

    final confirmCompleteError = state.confirmCompleteError;
    if (confirmCompleteError != null && confirmCompleteError.isNotEmpty) {
      context.showMessage(confirmCompleteError, type: SnackBarType.error);
      return;
    }

    // Quét mã đợt kiểm kê thành công → mở thẳng màn chi tiết phiếu.
    final opened = state.openedCountFromScan;
    if (opened != null) {
      bloc.add(const InventoryCheckSaleEvent.clearScanCountResult());
      _openSheetScreen(opened);
      return;
    }

    // Quét mã đợt không tìm thấy đợt kiểm kê tương ứng.
    final scanCountMessage = state.scanCountMessage;
    if (scanCountMessage != null && scanCountMessage.isNotEmpty) {
      context.showMessage(scanCountMessage, type: SnackBarType.error);
      bloc.add(const InventoryCheckSaleEvent.clearScanCountResult());
    }
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: const Text('Kiểm kê kho'),
        onBackTap: () => onBack(context),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Quét mã đợt kiểm kê',
            onPressed: _handleScanCountCode,
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_outlined),
            tooltip: 'Chọn ngày',
            onPressed: _pickDateRange,
          ),
          BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.searchKeyword != curr.searchKeyword ||
                prev.employeeId != curr.employeeId ||
                prev.warehouseId != curr.warehouseId ||
                prev.productGroupId != curr.productGroupId,
            builder: (context, state) => IconButton(
              icon: Icon(
                Icons.tune,
                color: _hasFilter(state) ? AppColors.primaryERP : null,
              ),
              tooltip: 'Bộ lọc',
              onPressed: _showFilterSheet,
            ),
          ),
        ],
      ),
      body: _buildContent(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryERP,
        foregroundColor: Colors.white,
        elevation: 6,
        tooltip: 'Tạo đợt kiểm kê',
        onPressed: () async {
          final created = await context.push<bool>(
            RouteNames.warehouseSaleInventoryCheckAdd,
            // Truyền khu vực xuống để màn tạo tự map kho kiểm kê (vd. HN →
            // kho HN) và tải sẵn nhóm sản phẩm của kho đó.
            extra: {'areaId': widget.areaId},
          );
          if (!mounted) return;
          if (created == true) {
            bloc.add(const InventoryCheckSaleEvent.fetch());
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Đang có ít nhất một bộ lọc đang áp dụng hay không.
  bool _hasFilter(InventoryCheckSaleState state) =>
      state.searchKeyword.isNotEmpty ||
      state.employeeId != null ||
      state.warehouseId != null ||
      state.productGroupId != null;

  /// Nội dung chính: loading / lỗi / rỗng / danh sách theo bộ lọc hiện tại.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      if (state.status == BaseStateStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state.status == BaseStateStatus.failed) {
        return SaleGdnErrorView(
          message: state.message ?? 'Đã xảy ra lỗi',
          onRetry: () => bloc.add(const InventoryCheckSaleEvent.fetch()),
        );
      }
      final items = state.visibleItems;
      if (items.isEmpty) {
        return SaleGdnEmptyView(
          message: _hasFilter(state)
              ? 'Không tìm thấy đợt kiểm kê'
              : 'Chưa có đợt kiểm kê nào',
        );
      }
      return RefreshIndicator(
        onRefresh: () async => bloc.add(const InventoryCheckSaleEvent.fetch()),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: items.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return _ListHeader(
                total: items.length,
                dateStart: state.dateStart,
                dateEnd: state.dateEnd,
                isFiltered: _hasFilter(state),
              );
            }
            final item = items[index - 1];
            final itemId = item.id;
            return InventoryCheckSaleCard(
              item: item,
              onTap: itemId == null ? null : () => _openMenu(item),
            );
          },
        ),
      );
    });
  }

  /// Quét barcode / QR mã đợt kiểm kê để mở thẳng phiếu tương ứng.
  ///
  /// Mã đợt được in trên phiếu kiểm kê (vd. `KiemKe_20261106_01`).
  Future<void> _handleScanCountCode() async {
    // Tạm ngừng trigger trong lúc mở màn quét camera để tránh nhận mã 2 lần.
    _stopScanListening();
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã đợt kiểm kê',
    );
    if (!mounted) return;
    _startScanListening();
    if (code == null || code.trim().isEmpty) return;
    bloc.add(InventoryCheckSaleEvent.findCountByCode(code.trim()));
  }

  /// Mở menu thao tác khi bấm vào card đợt kiểm kê.
  ///
  /// Menu gồm: chi tiết, chỉnh sửa, hoàn thành / mở lại, xoá.
  Future<void> _openMenu(InventoryCountSaleItem item) async {
    final id = item.id;
    if (id == null) return;

    final isComplete = item.isComplete ?? false;

    final actionId = await InventoryCheckSaleMenuSheet.show(
      context,
      countCode: item.code,
      menuItems: InventoryCheckSaleMenuItem.itemsFor(isComplete: isComplete),
    );
    if (!mounted || actionId == null) return;

    switch (actionId) {
      case 'detail':
        await _openSheetScreen(item);
        break;
      case 'edit':
        await _openEditScreen(id);
        break;
      case 'delete':
        await _confirmDelete(item);
        break;
      case 'complete':
        await _confirmComplete(item, isComplete: true);
        break;
      case 'reopen':
        await _confirmComplete(item, isComplete: false);
        break;
    }
  }

  /// Mở màn chỉnh sửa đợt kiểm kê, quay lại sẽ tải lại danh sách.
  Future<void> _openEditScreen(int id) async {
    final updated = await context.push<bool>(
      RouteNames.warehouseSaleInventoryCheckEdit,
      extra: id,
    );
    if (!mounted) return;
    if (updated == true) {
      bloc.add(const InventoryCheckSaleEvent.fetch());
    }
  }

  /// Mở màn chi tiết phiếu kiểm kê (danh sách sản phẩm đã kiểm kê).
  ///
  /// Truyền kèm nhóm sản phẩm của đợt để màn chi tiết dựng đúng giao diện 2 tab
  /// (đợt chỉ kiểm kê 1 nhóm) ngay từ đầu, không phải chờ API phiếu trả về.
  ///
  /// Quay lại sẽ tải lại danh sách vì trạng thái hoàn thành có thể đã đổi.
  Future<void> _openSheetScreen(InventoryCountSaleItem item) async {
    final id = item.id;
    if (id == null) return;
    // Tạm ngừng nghe trigger để mã quét ở màn chi tiết không bị xử lý 2 lần
    // (màn chi tiết tự nghe trigger để quét sản phẩm).
    _stopScanListening();
    await context.push<bool>(
      RouteNames.warehouseSaleInventoryCheckSheet,
      extra: InventoryCheckSaleSheetArgs(
        countId: id,
        productGroupId: item.productGroupId,
      ),
    );
    if (!mounted) return;
    _startScanListening();
    bloc.add(const InventoryCheckSaleEvent.fetch());
  }

  /// Xác nhận xoá đợt kiểm kê — toàn bộ chi tiết kiểm kê liên quan cũng
  /// bị xoá theo.
  Future<void> _confirmDelete(InventoryCountSaleItem item) async {
    final id = item.id;
    if (id == null) return;

    final confirmed = await DialogService.showConfirmDelete(
      context: context,
      title: 'Xác nhận xoá',
      description:
          'Bạn có chắc muốn xoá đợt kiểm kê "${(item.code ?? '').trim()}" không? '
          'Toàn bộ chi tiết kiểm kê liên quan cũng sẽ bị xoá.',
    );
    if (!mounted || !confirmed) return;

    bloc.add(InventoryCheckSaleEvent.delete(id));
  }

  /// Xác nhận hoàn thành / mở lại đợt kiểm kê.
  ///
  /// [isComplete] = `true` → hoàn thành, `false` → mở lại.
  Future<void> _confirmComplete(
    InventoryCountSaleItem item, {
    required bool isComplete,
  }) async {
    final id = item.id;
    if (id == null) return;

    final confirmed = await DialogService.showConfirmInventoryCountComplete(
      context: context,
      countCode: item.code ?? '',
      isComplete: isComplete,
    );
    if (!mounted || !confirmed) return;

    bloc.add(
      InventoryCheckSaleEvent.confirmComplete(id: id, isComplete: isComplete),
    );
  }

  /// Mở bottom sheet chọn khoảng ngày; áp dụng xong sẽ tải lại danh sách.
  void _pickDateRange() {
    final state = bloc.state;
    final now = DateTime.now();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DateRangePicker(
        initialStart: state.dateStart ?? DateTime(now.year, now.month, 1),
        initialEnd: state.dateEnd ?? now,
        onApply: (start, end) => bloc.add(
          InventoryCheckSaleEvent.changeDateRange(
            dateStart: start,
            dateEnd: end,
          ),
        ),
      ),
    );
  }

  /// Mở bottom sheet bộ lọc (từ khoá, nhân viên kiểm kê, kho, nhóm SP,
  /// khoảng ngày).
  void _showFilterSheet() {
    final state = bloc.state;

    // Danh sách kho của sheet cần dữ liệu API → tải nếu chưa có.
    if (state.warehouses.isEmpty) {
      bloc.add(const InventoryCheckSaleEvent.fetchWarehouses());
    }

    InventoryCheckSaleFilterSheet.show(
      context,
      employees: state.employees,
      warehouses: state.warehouses,
      initialKeyword: state.searchKeyword,
      initialEmployeeId: state.employeeId,
      initialWarehouseId: state.warehouseId,
      initialProductGroupId: state.productGroupId,
      initialDateStart: state.dateStart,
      initialDateEnd: state.dateEnd,
      onLoadProductGroups: (warehouseId) => bloc.loadProductGroups(warehouseId),
      onApply:
          ({
            required String keyword,
            required int? employeeId,
            required int? warehouseId,
            required int? productGroupId,
            required DateTime? dateStart,
            required DateTime? dateEnd,
          }) {
            bloc.add(InventoryCheckSaleEvent.search(keyword));
            bloc.add(InventoryCheckSaleEvent.selectEmployee(employeeId));
            bloc.add(
              InventoryCheckSaleEvent.changeWarehouseFilter(warehouseId),
            );
            // Nhóm SP phải gửi sau kho vì đổi kho sẽ bỏ chọn nhóm.
            bloc.add(
              InventoryCheckSaleEvent.changeProductGroupFilter(productGroupId),
            );
            // Khoảng ngày là tham số server → chỉ gọi lại API khi thực sự đổi.
            if (dateStart != null &&
                dateEnd != null &&
                !_isSameRange(dateStart, dateEnd, state)) {
              bloc.add(
                InventoryCheckSaleEvent.changeDateRange(
                  dateStart: dateStart,
                  dateEnd: dateEnd,
                ),
              );
            }
          },
      onPickDateRange: (start, end) => _pickDateRangeFromSheet(start, end),
    );
  }

  /// Khoảng ngày đang chọn có giống khoảng ngày đang lọc hay không.
  bool _isSameRange(
    DateTime dateStart,
    DateTime dateEnd,
    InventoryCheckSaleState state,
  ) {
    final start = state.dateStart;
    final end = state.dateEnd;
    if (start == null || end == null) return false;
    return start.year == dateStart.year &&
        start.month == dateStart.month &&
        start.day == dateStart.day &&
        end.year == dateEnd.year &&
        end.month == dateEnd.month &&
        end.day == dateEnd.day;
  }

  /// Mở màn chọn khoảng ngày từ trong sheet lọc và trả về khoảng đã chọn.
  Future<DateTimeRange?> _pickDateRangeFromSheet(
    DateTime? start,
    DateTime? end,
  ) async {
    final now = DateTime.now();
    DateTimeRange? picked;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DateRangePicker(
        initialStart: start ?? DateTime(now.year, now.month, 1),
        initialEnd: end ?? now,
        onApply: (from, to) => picked = DateTimeRange(start: from, end: to),
      ),
    );

    return picked;
  }
}

/// Header hiển thị tổng số đợt kiểm kê và khoảng ngày đang lọc.
class _ListHeader extends StatelessWidget {
  const _ListHeader({
    required this.total,
    required this.dateStart,
    required this.dateEnd,
    required this.isFiltered,
  });

  final int total;
  final DateTime? dateStart;
  final DateTime? dateEnd;
  final bool isFiltered;

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM/yyyy');
    final hasRange = dateStart != null && dateEnd != null;
    final isSameDay =
        hasRange &&
        dateStart!.year == dateEnd!.year &&
        dateStart!.month == dateEnd!.month &&
        dateStart!.day == dateEnd!.day;
    final rangeText = !hasRange
        ? null
        : (isSameDay
              ? df.format(dateStart!)
              : '${df.format(dateStart!)} - ${df.format(dateEnd!)}');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryERP,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryERP.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(
                        '$total',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.1,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'đợt',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Text(
                  isFiltered ? 'Đang lọc' : 'Tổng số đợt kiểm kê',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          if (rangeText != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.event_outlined,
                    size: 14,
                    color: AppColors.primaryERP,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    rangeText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryERP,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
