import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/dialog/base_dialog/base_dialog.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';

/// Dialog báo các phiếu đang chọn không tương ứng với cách đăng ký trả.
///
/// Danh sách cuộn được để hiển thị đầy đủ các phiếu bị lệch (mã + tên sản
/// phẩm) — snackbar không đủ chỗ để hiển thị dài.
class BorrowHistoryQrMismatchDialog extends StatelessWidget {
  const BorrowHistoryQrMismatchDialog({
    super.key,
    required this.mismatchedItems,
    required this.hasQr,
  });

  /// Các phiếu bị lệch so với cách đăng ký trả đang chọn.
  final List<BorrowHistoryItem> mismatchedItems;

  /// Cách đăng ký trả đang chọn (`true` = có QR, `false` = không QR).
  final bool hasQr;

  /// Mở dialog báo lệch.
  static Future<void> show(
    BuildContext context, {
    required List<BorrowHistoryItem> mismatchedItems,
    required bool hasQr,
  }) {
    return BaseDialog.oneOptionDialog(
      context: context,
      image: const Icon(
        Icons.warning_amber_rounded,
        size: 56,
        color: AppColors.stateWarningColor,
      ),
      title: 'Phiếu chưa phù hợp',
      descriptionWidget: _Description(
        mismatchedItems: mismatchedItems,
        hasQr: hasQr,
      ),
      contentButton: 'Đã hiểu',
      onTapFunc: () => onBack(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _Description(mismatchedItems: mismatchedItems, hasQr: hasQr);
  }
}

/// Nội dung dialog: lý do lệch + danh sách phiếu bị lệch.
class _Description extends StatelessWidget {
  const _Description({required this.mismatchedItems, required this.hasQr});

  final List<BorrowHistoryItem> mismatchedItems;
  final bool hasQr;

  @override
  Widget build(BuildContext context) {
    final reason = hasQr
        ? 'Các phiếu dưới đây chưa có mã QR, không thể đăng ký trả có QR:'
        : 'Các phiếu dưới đây đã có mã QR, không thể đăng ký trả không QR:';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          reason,
          style: const TextStyle(
            fontSize: 13.5,
            height: 1.4,
            color: AppColors.heading,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Vui lòng bỏ chọn các phiếu này rồi đăng ký trả theo đúng chức năng.',
          style: TextStyle(
            fontSize: 12.5,
            height: 1.4,
            color: AppColors.gray,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.35,
          ),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: mismatchedItems.length,
            separatorBuilder: (_, _) => const SizedBox(height: 6),
            itemBuilder: (context, index) {
              final item = mismatchedItems[index];
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      hasQr
                          ? Icons.qr_code_2_outlined
                          : Icons.qr_code_2_rounded,
                      size: 16,
                      color: AppColors.gray,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (item.productCode ?? '').trim().isEmpty
                                ? 'Phiếu #${item.id}'
                                : (item.productCode ?? '').trim(),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryERP,
                            ),
                          ),
                          if ((item.productName ?? '')
                              .trim()
                              .isNotEmpty)
                            Text(
                              (item.productName ?? '').trim(),
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.enableText,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          Text(
                            hasQr ? 'Chưa có mã QR' : 'Đã có mã QR',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.stateWarningColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
