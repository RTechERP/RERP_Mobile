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
  @override
  void initState() {
    super.initState();
    bloc.add(BorrowReturnQrEvent.load(historyIds: widget.historyIds));
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: const Text('Đăng ký trả - Quét QR'),
        onBackTap: () => onBack(context),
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
                _ProgressHeader(state: state),
                const SizedBox(height: 10),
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
            onScanProduct: _scanProductQr,
            onManualProduct: _manualProductQr,
            onScanLocation: _scanLocationQr,
            onManualLocation: _manualLocationQr,
            onSubmit: _submit,
          ),
        ],
      );
    });
  }

  /// Quét mã QR sản phẩm trả của phiếu đang chọn.
  Future<void> _scanProductQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã QR sản phẩm trả',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanProductQr(itemId: itemId, code: code));
  }

  /// Nhập tay mã QR sản phẩm trả của phiếu đang chọn.
  Future<void> _manualProductQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await BorrowReturnManualInputDialog.show(
      context,
      title: 'Nhập mã QR sản phẩm trả',
      hint: 'Nhập mã QR sản phẩm',
      helperText: 'Ví dụ: 103093',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanProductQr(itemId: itemId, code: code));
  }

  /// Quét mã QR vị trí trả của phiếu đang chọn.
  Future<void> _scanLocationQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã QR vị trí trả',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanLocationQr(itemId: itemId, code: code));
  }

  /// Nhập tay mã QR vị trí trả của phiếu đang chọn.
  Future<void> _manualLocationQr() async {
    final itemId = bloc.state.selectedItemId;
    if (itemId == null) return;

    final code = await BorrowReturnManualInputDialog.show(
      context,
      title: 'Nhập mã QR vị trí trả',
      hint: 'Nhập mã vị trí',
      helperText: 'Ví dụ: LOC:HN.DEMO.K2.T6.VT2',
    );
    if (!mounted || code == null) return;
    bloc.add(BorrowReturnQrEvent.scanLocationQr(itemId: itemId, code: code));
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
    if (result.returnFailedCount > 0) {
      showMessage(
        context,
        'Đăng ký trả ${result.returnedCount} sản phẩm thành công, '
        '${result.returnFailedCount} sản phẩm thất bại',
        type: SnackBarType.error,
      );
    } else {
      showMessage(
        context,
        'Đăng ký trả ${result.returnedCount} sản phẩm thành công',
      );
    }

    if (mounted) onBack(context);
  }
}

/// Header tiến trình quét — 1 dòng gọn.
class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.state});

  final BorrowReturnQrState state;

  @override
  Widget build(BuildContext context) {
    final total = state.items.length;
    final ready = state.readyCount;
    final isDone = total > 0 && ready == total;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isDone
            ? AppColors.stateSuccessColor.withValues(alpha: 0.08)
            : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? AppColors.stateSuccessColor.withValues(alpha: 0.35)
              : AppColors.borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.task_alt_rounded : Icons.qr_code_scanner_rounded,
            size: 17,
            color: isDone ? AppColors.stateSuccessColor : AppColors.primaryERP,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Đã quét đủ $ready/$total phiếu',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: isDone ? AppColors.stateSuccessColor : AppColors.heading,
              ),
            ),
          ),
          SizedBox(
            width: 80,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : ready / total,
                minHeight: 5,
                backgroundColor: AppColors.borderColor,
                valueColor: AlwaysStoppedAnimation(
                  isDone ? AppColors.stateSuccessColor : AppColors.primaryERP,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Panel quét 2 loại mã của phiếu đang chọn + nút đăng ký trả.
class _ScanPanel extends StatelessWidget {
  const _ScanPanel({
    required this.state,
    required this.onScanProduct,
    required this.onManualProduct,
    required this.onScanLocation,
    required this.onManualLocation,
    required this.onSubmit,
  });

  final BorrowReturnQrState state;
  final VoidCallback onScanProduct;
  final VoidCallback onManualProduct;
  final VoidCallback onScanLocation;
  final VoidCallback onManualLocation;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final selected = state.selectedItem;
    final itemKey = selected?.key ?? 0;
    final productCode = state.scannedProductCodes[itemKey] ?? '';
    final locationText = state.scannedLocationTexts[itemKey] ?? '';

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
              label: 'Mã QR sản phẩm',
              hint: 'Nhập mã QR sản phẩm',
              icon: Icons.qr_code_2_rounded,
              onScan: onScanProduct,
              onManualInput: onManualProduct,
              isDone: productCode.isNotEmpty,
              doneText: productCode,
              errorText: state.productScanErrors[itemKey],
            ),
            const SizedBox(height: 8),
            BorrowReturnScanField(
              label: 'Mã QR vị trí',
              hint: 'Nhập mã vị trí',
              icon: Icons.place_rounded,
              onScan: onScanLocation,
              onManualInput: onManualLocation,
              isDone: locationText.isNotEmpty,
              doneText: locationText,
              errorText: state.locationScanErrors[itemKey],
            ),
            if (state.isReturning) ...[
              const SizedBox(height: 10),
              _Progress(state: state),
            ],
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: state.isReturning ? null : onSubmit,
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
