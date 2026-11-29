import 'package:flutter/material.dart';

import 'material_category_design.dart';

/// Header hiển thị số lượng danh mục vật tư.
class MaterialCategoryHeader extends StatelessWidget {
  const MaterialCategoryHeader({super.key, required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: McSurface.accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.category_outlined,
            color: McSurface.accent,
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '$total vật tư',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: McSurface.textMain,
          ),
        ),
      ],
    );
  }
}
