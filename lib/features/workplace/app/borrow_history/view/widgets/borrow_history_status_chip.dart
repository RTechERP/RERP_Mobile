import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';

/// Chip trạng thái của một phiếu mượn sản phẩm.
///
/// Bố cục: các chip trạng thái xếp bên trái, chip mã QR nằm ở góc phải:
/// - Chip phiếu: `Đang mượn` / `Đăng ký trả` / `Đã trả`.
/// - Chip xác nhận vị trí: `Vị trí` / `Chưa có QR` — chỉ hiện khi
///   phiếu ở trạng thái `Đăng ký trả`. Màu xanh khi đã xác nhận vị trí, vàng
///   khi còn chờ xác nhận.
/// - Chip duyệt: `Đã duyệt`.
/// - Chip mã QR: hiển thị `ProductQRCode` của sản phẩm.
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

  /// Màu nhận diện của chip xác nhận vị trí.
  ///
  /// Đã xác nhận vị trí → xanh, còn chờ xác nhận → vàng.
  Color get _qrColor {
    if (item.isLocationConfirmed) return AppColors.stateSuccessColor;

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
      if (item.qrConfirmLabel != null)
        _Chip(
          label: item.qrConfirmLabel!,
          color: _qrColor,
          icon: item.isLocationConfirmed
              ? Icons.check_circle_outline
              : Icons.schedule_outlined,
        ),
      if (item.approveLabel != null)
        _Chip(
          label: item.approveLabel!,
          color: AppColors.stateSuccessColor,
          icon: Icons.check_circle_outline,
        ),
    ];

    final qrCode = (item.productQrCode ?? '').trim();

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              for (var i = 0; i < chips.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Flexible(child: chips[i]),
              ],
            ],
          ),
        ),
        if (qrCode.isNotEmpty) ...[
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 130),
            child: _Chip(
              label: qrCode,
              color: AppColors.primaryERP,
              icon: Icons.qr_code_2_rounded,
            ),
          ),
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
