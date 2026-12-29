import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Dòng thông tin dạng icon + nhãn + giá trị.
///
/// Dùng cho các mã định danh của sản phẩm: cột nhãn cố định giúp admin so
/// sánh giữa các thẻ rất nhanh bằng mắt.
class ProductLookupInfoRow extends StatelessWidget {
  const ProductLookupInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.labelWidth = 86,
  });

  /// Icon đại diện cho trường.
  final IconData icon;

  /// Nhãn của trường.
  final String label;

  /// Giá trị hiển thị.
  final String value;

  /// Bề rộng cố định của cột nhãn.
  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 14, color: AppColors.gray),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.gray,
                height: 1.3,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.enableText,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
