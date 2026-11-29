import 'package:flutter/material.dart';

import 'material_category_design.dart';

/// Empty state view cho danh sách material category.
class MaterialCategoryEmptyView extends StatelessWidget {
  const MaterialCategoryEmptyView({super.key, this.hasSearch = false});

  /// Đang lọc theo từ khoá hay không — đổi nội dung gợi ý cho phù hợp.
  final bool hasSearch;

  @override
  Widget build(BuildContext context) {
    return McEmptyState(
      icon: Icons.category_outlined,
      title: hasSearch ? 'Không tìm thấy vật tư phù hợp' : 'Chưa có vật tư nào',
      subtitle: hasSearch
          ? 'Thử từ khoá khác hoặc xoá bộ lọc'
          : 'Vật tư sẽ hiển thị khi phiên bản được chọn',
    );
  }
}
