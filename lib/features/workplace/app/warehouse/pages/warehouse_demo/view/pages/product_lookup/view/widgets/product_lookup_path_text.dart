import 'package:flutter/material.dart';

/// Hiển thị đường dẫn phân cấp dạng các cấp nối bằng `›`.
///
/// Mỗi cấp là 1 phần tử riêng trong [Wrap] nên khi đường dẫn dài, các cấp
/// sau sẽ tự xuống dòng — không bị cắt bằng dấu "...".
class ProductLookupPathText extends StatelessWidget {
  const ProductLookupPathText({
    super.key,
    required this.parts,
    required this.color,
  });

  /// Các cấp của đường dẫn (vd. `Kệ 9`, `Tầng 3`, `Vị trí 3`, `33533`).
  final List<String> parts;

  /// Màu chữ.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 2,
      children: [
        for (var i = 0; i < parts.length; i++) ...[
          if (i > 0)
            Text(
              '›',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color.withValues(alpha: 0.5),
                height: 1.2,
              ),
            ),
          Text(
            parts[i],
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}
