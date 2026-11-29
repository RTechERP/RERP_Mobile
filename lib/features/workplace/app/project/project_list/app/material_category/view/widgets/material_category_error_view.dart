import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

import 'material_category_design.dart';

/// Error state view cho danh sách material category.
class MaterialCategoryErrorView extends StatelessWidget {
  const MaterialCategoryErrorView({super.key, required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return McEmptyState(
      icon: Icons.error_outline_rounded,
      title: 'Không tải được danh sách vật tư',
      subtitle: (message == null || message!.isEmpty)
          ? 'Có lỗi xảy ra, vui lòng thử lại'
          : message,
      color: AppColors.red,
    );
  }
}
