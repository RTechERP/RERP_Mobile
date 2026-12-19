import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/common/widgets/date_range_picker.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/widgets/list_header.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/bloc/borrow_history_bloc.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_card.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_detail_sheet.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_qr_mismatch_dialog.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_selection_bar.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_empty_view.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';
import 'package:rtc_erp/routes/route_names.dart';

/// Màn "Lịch sử mượn": danh sách sản phẩm người dùng đang mượn / đã đăng ký
/// trả, lấy theo `userID` của người đang đăng nhập.
class BorrowHistoryScreen extends StatefulWidget {
  const BorrowHistoryScreen({super.key});

  @override
  State<BorrowHistoryScreen> createState() => _BorrowHistoryScreenState();
}

class _BorrowHistoryScreenState
    extends
        BaseState<
          BorrowHistoryScreen,
          BorrowHistoryEvent,
          BorrowHistoryState,
          BorrowHistoryBloc
        > {
  @override
  void initState() {
    super.initState();
    bloc.add(const BorrowHistoryEvent.fetch());
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: const Text('Lịch sử mượn'),
        onBackTap: () => onBack(context),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month_outlined),
            tooltip: 'Chọn ngày',
            onPressed: _pickDateRange,
          ),
          BlocBuilder<BorrowHistoryBloc, BorrowHistoryState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.visibleItems.length != curr.visibleItems.length ||
                prev.isSelectionMode != curr.isSelectionMode,
            builder: (context, state) => IconButton(
              icon: Icon(
                state.isSelectionMode ? Icons.deselect : Icons.checklist_rtl,
                color: state.isSelectionMode ? AppColors.primaryERP : null,
              ),
              tooltip: state.isSelectionMode
                  ? 'Bỏ chọn tất cả'
                  : 'Chọn tất cả phiếu',
              onPressed: state.visibleItems.isEmpty
                  ? null
                  : () => bloc.add(
                      state.isSelectionMode
                          ? const BorrowHistoryEvent.clearSelection()
                          : const BorrowHistoryEvent.selectAll(),
                    ),
            ),
          ),
          BlocBuilder<BorrowHistoryBloc, BorrowHistoryState>(
            bloc: bloc,
            buildWhen: (prev, curr) => prev.hasFilter != curr.hasFilter,
            builder: (context, state) => IconButton(
              icon: Icon(
                Icons.filter_alt_outlined,
                color: state.hasFilter ? AppColors.primaryERP : null,
              ),
              tooltip: 'Bộ lọc',
              onPressed: _openFilterSheet,
            ),
          ),
        ],
      ),
      body: _buildContent(),
    );
  }

  /// Nội dung chính: loading / lỗi / rỗng / danh sách theo bộ lọc hiện tại.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      if (state.status == BaseStateStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state.status == BaseStateStatus.failed && state.items.isEmpty) {
        return SaleGdnErrorView(
          message: state.message ?? 'Đã xảy ra lỗi',
          onRetry: () => bloc.add(const BorrowHistoryEvent.fetch()),
        );
      }

      final items = state.visibleItems;

      return Column(
        children: [
          ListHeader(
            total: items.length,
            dateStart: state.dateStart,
            dateEnd: state.dateEnd,
            isSearching: state.searchKeyword.trim().isNotEmpty,
            unitLabel: 'phiếu',
          ),
          Expanded(
            child: items.isEmpty
                ? SaleGdnEmptyView(
                    message: state.hasFilter
                        ? 'Không tìm thấy phiếu mượn phù hợp'
                        : 'Bạn chưa có phiếu mượn nào',
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      bloc.add(const BorrowHistoryEvent.fetch());
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final id = item.id ?? 0;
                        return BorrowHistoryCard(
                          item: item,
                          selected: state.selectedIds.contains(id),
                          selectionEnabled: !item.isReturnRegistered,
                          onToggleSelection: () => _toggleSelection(item),
                          onTap: () => _openDetail(item),
                        );
                      },
                    ),
                  ),
          ),
          if (state.isSelectionMode)
            BorrowHistorySelectionBar(
              selectedCount: state.selectedIds.length,
              totalCount: state.selectableVisibleItems.length,
              isAllSelected: state.isAllSelected,
              returnTotal: state.returnTotal,
              returnedCount: state.returnedCount,
              onSelectAll: () =>
                  bloc.add(const BorrowHistoryEvent.selectAll()),
              onClearSelection: () =>
                  bloc.add(const BorrowHistoryEvent.clearSelection()),
              onReturnWithQr: () => _handleReturn(hasQr: true),
              onReturnWithoutQr: () => _handleReturn(hasQr: false),
              isReturning: state.isReturning,
            ),
        ],
      );
    });
  }

  /// Bấm vào card → mở BottomSheet chi tiết phiếu mượn.
  Future<void> _openDetail(BorrowHistoryItem item) async {
    await BorrowHistoryDetailSheet.show(context, item);
  }

  /// Bấm checkbox → tick chọn phiếu.
  ///
  /// Bỏ chọn (bấm lần 2) thì không làm gì thêm.
  void _toggleSelection(BorrowHistoryItem item) {
    final id = item.id ?? 0;
    if (id == 0) return;
    bloc.add(BorrowHistoryEvent.toggleSelection(id: id));
  }

  /// Các phiếu đang chọn, tách theo việc có mã QR hay không.
  ///
  /// - `withQr` → các phiếu có `ProductQRCode`.
  /// - `withoutQr` → các phiếu chưa có `ProductQRCode`.
  ({List<BorrowHistoryItem> withQr, List<BorrowHistoryItem> withoutQr})
  _splitSelectedByQr(BorrowHistoryState state) {
    final withQr = <BorrowHistoryItem>[];
    final withoutQr = <BorrowHistoryItem>[];

    for (final item in state.items) {
      if (!state.selectedIds.contains(item.id ?? 0)) continue;
      if (item.hasProductQrCode) {
        withQr.add(item);
      } else {
        withoutQr.add(item);
      }
    }

    return (withQr: withQr, withoutQr: withoutQr);
  }

  /// Đăng ký trả các phiếu đang chọn.
  ///
  /// - `Trả - QR`: cần quét mã QR xác nhận vị trí trả (chưa nối API).
  /// - `Trả - Không QR`: xác nhận rồi gọi API đăng ký trả (`return-productrtc`
  ///   với `ForceReturnWithoutLocation` = true).
  ///
  /// Nếu có phiếu không tương ứp với cách đăng ký trả → hiện thông báo chỉ rõ
  /// các phiếu bị lệch để người dùng quyết định lại.
  Future<void> _handleReturn({required bool hasQr}) async {
    final state = bloc.state;
    final count = state.selectedIds.length;
    if (count == 0) return;

    final split = _splitSelectedByQr(state);
    final mismatched = hasQr ? split.withoutQr : split.withQr;
    if (mismatched.isNotEmpty) {
      await BorrowHistoryQrMismatchDialog.show(
        context,
        mismatchedItems: mismatched,
        hasQr: hasQr,
      );
      return;
    }

    if (hasQr) {
      await _openReturnQrScreen(state.selectedIds.toList());
      return;
    }

    final confirmed = await _confirmReturn();
    if (!confirmed || !mounted) return;

    final round = state.returnRound;
    bloc.add(const BorrowHistoryEvent.returnSelected());
    await bloc.stream.firstWhere((s) => s.returnRound > round);
    if (!mounted) return;

    _showReturnResult();
  }

  /// Mở màn đăng ký trả có quét QR cho các phiếu đã chọn.
  ///
  /// Quay lại màn lịch sử mượn thì tải lại danh sách để cập nhật trạng thái.
  /// Nếu màn QR báo đăng ký trả thành công (`result` = true) thì bỏ chọn các
  /// phiếu đã chọn, tránh giữ số phiếu cũ trên thanh chọn.
  Future<void> _openReturnQrScreen(List<int> historyIds) async {
    if (historyIds.isEmpty) return;

    final result = await context.push<bool>(
      RouteNames.borrowReturnQr,
      extra: historyIds,
    );
    if (!mounted) return;

    if (result == true) {
      bloc.add(const BorrowHistoryEvent.clearSelection());
    }

    bloc.add(const BorrowHistoryEvent.fetch());
  }

  /// Dialog xác nhận đăng ký trả.
  Future<bool> _confirmReturn() {
    return DialogService.showConfirmDialog(
      context: context,
      title: 'Xác nhận đăng ký trả',
      message:
          'Bạn có chắc chắn muốn đăng ký trả các sản phẩm đã chọn không? '
          '(Lưu ý: Cần quét xác nhận đúng vị trí trả để Admin duyệt trả)',
    );
  }

  /// Hiện thông báo kết quả đăng ký trả.
  void _showReturnResult() {
    final state = bloc.state;
    if (state.returnFailedCount > 0) {
      showMessage(
        context,
        'Đăng ký trả ${state.returnedCount} phiếu thành công, '
        '${state.returnFailedCount} phiếu thất bại',
        type: SnackBarType.error,
      );
    } else {
      showMessage(
        context,
        'Đăng ký trả ${state.returnedCount} phiếu thành công',
      );
    }
  }

  /// Mở bottom sheet chọn khoảng ngày; áp dụng xong sẽ tải lại danh sách.
  ///
  /// Giới hạn chọn từ ngày hiện tại của 6 năm trước đến ngày hiện tại.
  void _pickDateRange() {
    final state = bloc.state;
    final now = DateTime.now();
    final minDate = DateTime(now.year - 6, now.month, now.day);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DateRangePicker(
        initialStart: state.dateStart ?? minDate,
        initialEnd: state.dateEnd ?? now,
        minDate: minDate,
        maxDate: now,
        onApply: (start, end) => bloc.add(
          BorrowHistoryEvent.changeDateRange(dateStart: start, dateEnd: end),
        ),
      ),
    );
  }

  /// Mở bottom sheet bộ lọc (từ khoá + trạng thái).
  void _openFilterSheet() {
    final state = bloc.state;

    BorrowHistoryFilterSheet.show(
      context,
      initialKeyword: state.searchKeyword,
      initialStatuses: state.statuses,
      onApply:
          ({required String keyword, required List<int> statuses}) {
            bloc.add(
              BorrowHistoryEvent.applyFilter(
                keyword: keyword,
                statuses: statuses,
              ),
            );
          },
    );
  }
}
