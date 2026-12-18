import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Chip trạng thái kiểm kê dùng chung cho danh sách nhóm sản phẩm và vị trí.
///
/// - Còn sản phẩm chưa kiểm → chip vàng hiển thị số còn lại.
/// - Đã kiểm đủ → chip xanh "Xong".
/// Dòng dưới luôn là tỉ lệ `đã kiểm/tổng` để người dùng nắm tiến độ.
class InventoryCheckSaleProgressChip extends StatelessWidget {
  const InventoryCheckSaleProgressChip({
    super.key,
    required this.counted,
    required this.total,
  });

  /// Số sản phẩm đã kiểm.
  final int counted;

  /// Tổng số sản phẩm.
  final int total;

  @override
  Widget build(BuildContext context) {
    final uncounted = (total - counted).clamp(0, total);
    final (label, color) = switch (uncounted) {
      > 0 => ('$uncounted', AppColors.stateWarningColor),
      _ => ('Xong', AppColors.stateSuccessColor),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            '$counted/$total',
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}
