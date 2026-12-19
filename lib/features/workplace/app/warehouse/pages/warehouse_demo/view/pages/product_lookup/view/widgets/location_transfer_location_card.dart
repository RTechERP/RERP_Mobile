import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Thẻ hiển thị vị trí hiện tại của sản phẩm đang chuyển.
///
/// Gồm nhãn, đường dẫn vị trí đầy đủ và số liệu sản phẩm / mã QR trong
/// phạm vi vị trí đó.
class LocationTransferLocationCard extends StatelessWidget {
  const LocationTransferLocationCard({
    super.key,
    required this.locationLabel,
    this.productCount = 0,
    this.qrCount = 0,
  });

  /// Đường dẫn vị trí đầy đủ (vd. `Kệ 3 - Tầng 6 - New`).
  final String locationLabel;

  /// Số sản phẩm trong phạm vi vị trí.
  final int productCount;

  /// Số mã QR trong phạm vi vị trí.
  final int qrCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.secondaryERP.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.secondaryERP.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.secondaryERP.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.place_rounded,
              size: 18,
              color: AppColors.secondaryERP,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Vị trí hiện tại',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                    color: AppColors.secondaryERP,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  locationLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    _InfoPill(
                      icon: Icons.inventory_2_outlined,
                      text: '$productCount sản phẩm',
                    ),
                    const SizedBox(width: 6),
                    _InfoPill(
                      icon: Icons.qr_code_2_rounded,
                      text: '$qrCount mã QR',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip thông tin nhỏ trong thẻ vị trí.
class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.text});

  /// Icon kèm nhãn.
  final IconData icon;

  /// Nội dung hiển thị.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: AppColors.gray),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: AppColors.enableText,
            ),
          ),
        ],
      ),
    );
  }
}

/// Mũi tên chỉ hướng từ vị trí hiện tại xuống vị trí mới.
class LocationTransferArrow extends StatelessWidget {
  const LocationTransferArrow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 1.5, height: 10, color: AppColors.borderColor),
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.primaryERP.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_downward_rounded,
              size: 14,
              color: AppColors.primaryERP,
            ),
          ),
        ],
      ),
    );
  }
}
