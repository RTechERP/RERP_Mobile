import 'package:flutter/material.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/base/widgets/qr_barcode_scanner_page.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_return_qr_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/bloc/borrow_return_qr_bloc.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_return_qr_item_card.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_return_scan_field.dart';

/// Màn đăng ký trả có quét QR.
///
/// Mỗi phiếu (sản phẩm) giữ state quét riêng. Người dùng bấm 1 phiếu để chọn,
/// sau đó phần quét / nhập tay bên dưới sẽ thao tác trên đúng phiếu đó:
/// - Mã QR sản phẩm trả (khớp `ProductQRCode` của sản phẩm).
/// - Mã QR vị trí trả (khớp 1 vị trí trong kho).
class BorrowReturnQrScreen extends StatefulWidget {
  const BorrowReturnQrScreen({super.key, required this.historyIds});

  /// Danh sách id phiếu mượn đã chọn.
  final List<int> historyIds;

  @override
  State<BorrowReturnQrScreen> createState() => _BorrowReturnQrScreenState();
}

class _BorrowReturnQrScreenState
    extends
        BaseState<
          BorrowReturnQrScreen,
          BorrowReturnQrEvent,
          BorrowReturnQrState,
          BorrowReturnQrBloc
        > {
  /// Lần phát sinh thông báo quét đã hiển thị — tránh hiện lại khi state
  /// thay đổi vì lý do khác.
  int _shownScanRound = 0;

  @override
  void initState() {
    super.initState();
    bloc.add(BorrowReturnQrEvent.load(historyIds: widget.historyIds));
  }

  /// Bắt thông báo kết quả quét để hiển thị bằng snackbar.
  @override
  void listener(BuildContext context, BorrowReturnQrState state) {
    if (state.scanMessageRound == _shownScanRound) return;

    final message = state.scanMessage;
    if (message == null || message.isEmpty) return;

    _shownScanRound = state.scanMessageRound;
    showMessage(
      context,
      message,
      type: state.isScanMessageError ? SnackBarType.error : SnackBarType.success,
    );
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: const Text('Đăng ký trả - Quét QR'),
        onBackTap: () => onBack(context),
        actions: [
          blocBuilder(
            (context, state) => _ReadyCounter(
              ready: state.readyCount,
              total: state.items.length,
            ),
          ),
        ],
      ),
      body: _buildContent(),
    );
  }

  /// Nội dung màn: loading / lỗi / danh sách sản phẩm + panel quét.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      if (state.status == BaseStateStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state.status == BaseStateStatus.failed && state.items.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 48,
                  color: AppColors.stateErrorColor,
                ),
                const SizedBox(height: 12),
                Text(
                  state.message ?? 'Đã xảy ra lỗi',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: AppColors.gray),
                ),
              ],
            ),
          ),
        );
      }

      return Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              children: [
                for (var i = 0; i < state.items.length; i++)
                  BorrowReturnQrItemCard(
                    item: state.items[i],
                    index: i + 1,
                    isProductScanned: state.scannedProductCodes.containsKey(
                      state.items[i].key,
                    ),
                    scannedProductText:
                        state.scannedProductCodes[state.items[i].key] ?? '',
                    isLocationScanned: state.scannedLocationIds.containsKey(
                      state.items[i].key,
                    ),
                    scannedLocationText:
                        state.scannedLocationTexts[state.items[i].key] ?? '',
                    isSelected: state.selectedItemId == state.items[i].key,
                    onTap: () => bloc.add(
                      BorrowReturnQrEvent.selectItem(state.items[i].key),
                    ),
                  ),
              ],
            ),
          ),
          _ScanPanel(
            state: state,
            onScan: _scanQr,
            onManualInput: _manualQr,
            onSubmit: _submit,
          ),
        ],
      );
    });
  }

  /// Quét mã QR (sản phẩm hoặc vị trí) của phiếu đang chọn.
  ///
  /// Hệ thống tự nhận diện loại mã sau khi quét.
  Future<void> _scanQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã QR',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanQr(itemId: itemId, code: code));
  }

  /// Nhập tay mã QR (sản phẩm hoặc vị trí) của phiếu đang chọn.
  Future<void> _manualQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await BorrowReturnManualInputDialog.show(
      context,
      title: 'Nhập mã QR',
      hint: 'Nhập mã QR sản phẩm hoặc vị trí',
      helperText: 'Ví dụ: 103093 hoặc LOC:HN.DEMO.K2.T6.VT2',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanQr(itemId: itemId, code: code));
  }

  /// Đăng ký trả toàn bộ sản phẩm đã quét đủ.
  Future<void> _submit() async {
    final state = bloc.state;
    if (!state.canSubmit) {
      showMessage(
        context,
        state.pendingItems.isNotEmpty
            ? 'Còn ${state.pendingItems.length} phiếu chưa quét đủ mã QR sản phẩm và vị trí'
            : 'Vui lòng quét đủ mã QR sản phẩm và mã QR vị trí cho từng phiếu',
        type: SnackBarType.error,
      );
      return;
    }

    final confirmed = await DialogService.showConfirmDialog(
      context: context,
      title: 'Xác nhận đăng ký trả',
      message:
          'Bạn có chắc chắn muốn đăng ký trả ${state.items.length} sản phẩm đã '
          'quét QR không?',
    );
    if (!confirmed || !mounted) return;

    final round = state.returnRound;
    bloc.add(const BorrowReturnQrEvent.submit());
    await bloc.stream.firstWhere((s) => s.returnRound > round);
    if (!mounted) return;

    final result = bloc.state;
    final message = (result.returnMessage ?? '').trim();

    if (result.returnFailedCount > 0) {
      showMessage(
        context,
        message.isEmpty
            ? 'Đăng ký trả ${result.returnedCount} sản phẩm thành công, '
                  '${result.returnFailedCount} sản phẩm thất bại'
            : message,
        type: SnackBarType.error,
      );
    } else {
      showMessage(
        context,
        message.isEmpty
            ? 'Đăng ký trả ${result.returnedCount} sản phẩm thành công'
            : message,
      );
    }

    /// Trả kết quả cho màn lịch sử mượn: true = đã đăng ký trả thành công
    /// (màn gọi sẽ bỏ chọn các phiếu đã chọn).
    final succeeded = result.returnFailedCount == 0;
    if (mounted) onBack(context, result: succeeded);
  }
}

/// Badge đếm số phiếu đã quét đủ, hiển thị ở appBar.
class _ReadyCounter extends StatelessWidget {
  const _ReadyCounter({required this.ready, required this.total});

  /// Số phiếu đã quét đủ cả mã QR sản phẩm + mã QR vị trí.
  final int ready;

  /// Tổng số phiếu cần quét.
  final int total;

  @override
  Widget build(BuildContext context) {
    final isDone = total > 0 && ready == total;

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            color: isDone
                ? AppColors.stateSuccessColor.withValues(alpha: 0.1)
                : AppColors.primaryERP.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDone
                  ? AppColors.stateSuccessColor.withValues(alpha: 0.35)
                  : AppColors.primaryERP.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isDone ? Icons.task_alt_rounded : Icons.qr_code_scanner_rounded,
                size: 14,
                color: isDone
                    ? AppColors.stateSuccessColor
                    : AppColors.primaryERP,
              ),
              const SizedBox(width: 5),
              Text(
                '$ready/$total',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: isDone ? AppColors.stateSuccessColor : AppColors.heading,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Panel quét mã của phiếu đang chọn + nút đăng ký trả.
class _ScanPanel extends StatelessWidget {
  const _ScanPanel({
    required this.state,
    required this.onScan,
    required this.onManualInput,
    required this.onSubmit,
  });

  final BorrowReturnQrState state;
  final VoidCallback onScan;
  final VoidCallback onManualInput;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final selected = state.selectedItem;
    final itemKey = selected?.key ?? 0;
    final productCode = (state.scannedProductCodes[itemKey] ?? '').trim();
    final locationText = (state.scannedLocationTexts[itemKey] ?? '').trim();

    /// Gộp 2 mã đã quét để hiển thị gọn trên 1 ô.
    final scanned = [
      if (productCode.isNotEmpty) productCode,
      if (locationText.isNotEmpty) locationText,
    ].join(' · ');

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: AppColors.heading.withValues(alpha: 0.1),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
        border: const Border(
          top: BorderSide(color: AppColors.borderColor, width: 1),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SelectedBar(item: selected),
            const SizedBox(height: 8),
            BorrowReturnScanField(
              label: 'QR sản phẩm/vị trí',
              hint: 'Nhập mã QR sản phẩm hoặc vị trí',
              icon: Icons.qr_code_scanner_rounded,
              onScan: onScan,
              onManualInput: onManualInput,
              isDone: scanned.isNotEmpty,
              doneText: scanned,
            ),
            if (state.isReturning) ...[
              const SizedBox(height: 10),
              _Progress(state: state),
            ],
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: state.canSubmit && !state.isReturning
                    ? onSubmit
                    : null,
                icon: state.isReturning
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.check_circle_outline, size: 18),
                label: Text(
                  state.isReturning
                      ? 'Đang đăng ký trả...'
                      : 'Đăng ký trả (${state.readyCount}/${state.items.length})',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryERP,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.supportBtn,
                  disabledForegroundColor: AppColors.disableText,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dải nhỏ hiển thị phiếu đang chọn.
class _SelectedBar extends StatelessWidget {
  const _SelectedBar({required this.item});

  final BorrowReturnItem? item;

  @override
  Widget build(BuildContext context) {
    if (item == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: const Row(
          children: [
            Icon(Icons.touch_app_outlined, size: 15, color: AppColors.gray),
            SizedBox(width: 6),
            Text(
              'Bấm 1 phiếu ở trên để quét',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppColors.gray,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryERP.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryERP.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.radio_button_checked,
            size: 15,
            color: AppColors.primaryERP,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              'Đang quét: ${item!.productName ?? item!.productCode ?? '--'}',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Thanh tiến trình đăng ký trả.
class _Progress extends StatelessWidget {
  const _Progress({required this.state});

  final BorrowReturnQrState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: state.returnTotal == 0
                  ? 0
                  : state.returnedCount / state.returnTotal,
              minHeight: 6,
              backgroundColor: AppColors.borderColor,
              valueColor: const AlwaysStoppedAnimation(
                AppColors.stateSuccessColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${state.returnedCount}/${state.returnTotal}',
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppColors.stateSuccessColor,
          ),
        ),
      ],
    );
  }
}
