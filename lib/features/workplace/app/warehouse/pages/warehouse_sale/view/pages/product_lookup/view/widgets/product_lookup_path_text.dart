import 'package:flutter/material.dart';

/// Hiển thị đường dẫn phân cấp dạng các cấp nối bằng `›`.
///
/// Mỗi cấp là 1 phần tử riêng trong [Wrap] nên khi đường dẫn dài, các cấp
/// sau sẽ tự xuống dòng — không bị cắt bằng dấu "...". Cấp cuối cùng (vị trí
/// lá) được in đậm hơn các cấp cha để mắt bắt ngay vị trí cụ thể.
class ProductLookupSalePathText extends StatelessWidget {
  const ProductLookupSalePathText({
    super.key,
    required this.parts,
    required this.color,
    this.fontSize = 11.5,
  });

  /// Các cấp của đường dẫn (vd. `Dãy 2`, `Tầng 5`, `Kệ F5`, `F5.3`).
  final List<String> parts;

  /// Màu chữ.
  final Color color;

  /// Cỡ chữ của mỗi cấp.
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    if (parts.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 6,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < parts.length; i++) ...[
          if (i > 0)
            Text(
              '›',
              style: TextStyle(
                fontSize: fontSize - 0.5,
                fontWeight: FontWeight.w700,
                color: color.withValues(alpha: 0.45),
                height: 1.3,
              ),
            ),
          Text(
            parts[i],
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: i == parts.length - 1
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: i == parts.length - 1
                  ? color
                  : color.withValues(alpha: 0.8),
              height: 1.3,
            ),
          ),
        ],
      ],
    );
  }
}
