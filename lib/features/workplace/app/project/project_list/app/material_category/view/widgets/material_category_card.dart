import 'package:flutter/material.dart';

import '../../data/datasource/model/material_category_model.dart';
import 'material_category_design.dart';
import 'material_category_style.dart';

/// Card widget hiển thị thông tin một material category.
class MaterialCategoryCard extends StatelessWidget {
  const MaterialCategoryCard({super.key, required this.category, this.onTap});

  final MaterialCategoryItem category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final style = MaterialCategoryStyle.styleFor(category.id);

    return McCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: style.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(style.icon, color: style.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: McSurface.textMain,
                    height: 1.25,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      category.code,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: McSurface.textSub,
                      ),
                    ),
                    if (category.note != null && category.note!.isNotEmpty) ...[
                      const Text(
                        ' • ',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: McSurface.textSub,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          category.note!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: McSurface.textSub,
                            height: 1.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded, color: McSurface.textSub),
        ],
      ),
    );
  }
}
