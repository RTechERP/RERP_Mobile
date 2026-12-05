import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';

/// Chip trạng thái của một phiếu mượn sản phẩm.
///
/// Hiển thị 3 chip trên cùng 1 hàng:
/// - Chip phiếu: `Đang mượn` / `Đăng ký trả` / `Đã trả`.
/// - Chip QR: `Chưa có QR` / `Chờ xác nhận vị trí`.
/// - Chip duyệt: `Duyệt` / `Đã duyệt`.
class BorrowHistoryStatusChip extends StatelessWidget {
  const BorrowHistoryStatusChip({super.key, required this.item});

  /// Phiếu mượn cần hiển thị chip.
  final BorrowHistoryItem item;

  /// Màu nhận diện của chip trạng thái phiếu.
  Color get _statusColor {
    if (item.hasReturned) return AppColors.stateSuccessColor;
    switch (item.statusNew ?? item.status) {
      case 1:
        return AppColors.stateInfoColor;
      case 4:
        return AppColors.stateWarningColor;
      default:
        return AppColors.gray;
    }
  }

  /// Màu nhận diạn của chip tình trạng QR.
  Color get _qrColor {
    switch (item.locationConfirmStatus) {
      case 1:
      case 2:
        return AppColors.stateWarningColor;
      default:
        return AppColors.gray;
    }
  }

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      _Chip(
        label: item.hasReturned ? 'Đã trả' : item.statusLabel,
        color: _statusColor,
        icon: Icons.inventory_2_outlined,
      ),
      _Chip(
        label: item.qrConfirmLabel,
        color: _qrColor,
        icon: Icons.qr_code_2_outlined,
      ),
      if (item.approveLabel != null)
        _Chip(
          label: item.approveLabel!,
          color: AppColors.stateSuccessColor,
          icon: Icons.check_circle_outline,
        ),
    ];

    return Row(
      children: [
        for (var i = 0; i < chips.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Flexible(child: chips[i]),
        ],
      ],
    );
  }
}

/// Chip nhỏ hiển thị 1 nhãn trạng thái.
class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10.5, color: color),
          const SizedBox(width: 3),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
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
