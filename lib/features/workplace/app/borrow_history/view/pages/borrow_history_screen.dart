import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/common/widgets/date_range_picker.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/widgets/list_header.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/bloc/borrow_history_bloc.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_card.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_detail_sheet.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_menu_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_empty_view.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';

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
                        return BorrowHistoryCard(
                          item: item,
                          onTap: () => _openMenu(item),
                        );
                      },
                    ),
                  ),
          ),
        ],
      );
    });
  }

  /// Mở menu BottomSheet của phiếu mượn, xử lý hành động được chọn.
  Future<void> _openMenu(BorrowHistoryItem item) async {
    final actionId = await BorrowHistoryMenuSheet.show(
      context,
      productCode: (item.productCode ?? '').trim(),
    );
    if (actionId == null || !mounted) return;

    switch (actionId) {
      case 'detail':
        await BorrowHistoryDetailSheet.show(context, item);
        break;
      case 'return_qr':
        _handleReturn(item, hasQr: true);
        break;
      case 'return_no_qr':
        _handleReturn(item, hasQr: false);
        break;
    }
  }

  /// Xử lý hành động trả sản phẩm (có QR / không QR).
  ///
  /// TODO: nối API đăng ký trả sản phẩm khi có endpoint.
  void _handleReturn(BorrowHistoryItem item, {required bool hasQr}) {
    final code = (item.productCode ?? '').trim();
    showMessage(
      context,
      hasQr ? 'Trả sản phẩm có QR: $code' : 'Trả sản phẩm không QR: $code',
      type: SnackBarType.info,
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
        initialStart: state.dateStart ?? DateTime(now.year - 1, now.month, 1),
        initialEnd: state.dateEnd ?? now,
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
