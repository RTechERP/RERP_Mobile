import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Chip trạng thái mã QR ở đầu thẻ.
///
/// Hiển thị 1 trong 3 trạng thái: đang trong kho / đã xuất kho / chưa gán vị
/// trí — giúp admin lọc được sản phẩm cần xử lý ngay khi cuộn danh sách.
class ProductLookupStatusChip extends StatelessWidget {
  const ProductLookupStatusChip({
    super.key,
    required this.item,
    required this.isUnassigned,
  });

  /// Dòng sản phẩm.
  final ProductLookupItem item;

  /// Sản phẩm chưa được gán vị trí hay không.
  final bool isUnassigned;

  @override
  Widget build(BuildContext context) {
    final (text, color, background, icon) = isUnassigned
        ? (
            'Chưa gán vị trí',
            AppColors.warning,
            AppColors.stateWarningColor,
            Icons.error_outline,
          )
        : item.isInStock
        ? (
            item.qrStatusLabel.isEmpty ? 'Trong kho' : item.qrStatusLabel,
            AppColors.stateSuccessColor,
            AppColors.stateSuccessColor,
            Icons.check_circle_outline,
          )
        : (
            item.qrStatusLabel.isEmpty ? 'Đã xuất kho' : item.qrStatusLabel,
            AppColors.warning,
            AppColors.stateWarningColor,
            Icons.remove_circle_outline,
          );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: background.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: background.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip hiển thị mã QR của sản phẩm ở góc trên phải thẻ.
class ProductLookupQrChip extends StatelessWidget {
  const ProductLookupQrChip({super.key, required this.qrCode});

  /// Mã QR của sản phẩm.
  final String qrCode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.secondaryERP.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.secondaryERP.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.qr_code_2_outlined,
            size: 13,
            color: AppColors.secondaryERP,
          ),
          const SizedBox(width: 5),
          Text(
            qrCode,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.secondaryERP,
            ),
          ),
        ],
      ),
    );
  }
}
