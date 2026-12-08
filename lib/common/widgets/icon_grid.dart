// Widget lưới icon dùng chung cho các menu dạng "grid chọn chức năng".
//
// Gốc là UI lưới của màn "Tổng hợp cá nhân" (Personal Summary), được tách ra
// để tái sử dụng cho màn "Duyệt công" — cùng 1 cách hiển thị icon, badge số
// lượng và nhãn.

import 'package:flutter/material.dart';

import '../app_theme/app_colors.dart';

/// Mô tả 1 ô trong lưới icon.
///
/// Icon hiển thị theo [icon] (Material icon) hoặc [imageUrl] (ảnh trong
/// assets, khai báo qua `AppImages`) — ưu tiên [imageUrl] nếu có.
class IconGridItem {
  const IconGridItem({
    required this.label,
    this.icon,
    this.imageUrl,
  });

  /// Nhãn hiển thị dưới icon.
  final String label;

  /// Material icon (dùng khi không có [imageUrl]).
  final IconData? icon;

  /// Đường dẫn ảnh trong assets (dùng khi có, sẽ thay cho [icon]).
  final String? imageUrl;
}

/// Lưới icon (3 cột) — mỗi ô gồm icon, badge số lượng (nếu có) và nhãn.
///
/// - [selectedIndex] = null → không ô nào được chọn (kiểu menu, bấm để mở
///   chức năng).
/// - [selectedIndex] = index → ô đó được highlight (kiểu chọn tab).
class IconGrid extends StatelessWidget {
  const IconGrid({
    super.key,
    required this.items,
    required this.countOf,
    this.selectedIndex,
    this.onSelected,
    this.crossAxisCount = 3,
    this.crossAxisSpacing = 8,
    this.mainAxisSpacing = 8,
    this.childAspectRatio = 0.92,
    this.padding = const EdgeInsets.fromLTRB(16, 12, 16, 4),
  });

  /// Danh sách các ô (theo thứ tự hiển thị trong lưới).
  final List<IconGridItem> items;

  /// Hàm lấy số lượng của 1 ô (badge). Trả về 0 → không hiện badge.
  ///
  /// Nhận index của ô trong [items] để caller map trực tiếp sang nguồn dữ
  /// liệu tương ứng.
  final int Function(int index) countOf;

  /// Index của ô đang được chọn. null → không có ô nào được chọn.
  final int? selectedIndex;

  /// Callback khi người dùng bấm 1 ô.
  final ValueChanged<int>? onSelected;

  /// Số cột của lưới.
  final int crossAxisCount;

  /// Khoảng cách ngang giữa các ô.
  final double crossAxisSpacing;

  /// Khoảng cách dọc giữa các ô.
  final double mainAxisSpacing;

  /// Tỉ lệ chiều rộng / chiều cao của 1 ô.
  final double childAspectRatio;

  /// Padding bao quanh lưới.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing,
        mainAxisSpacing: mainAxisSpacing,
        childAspectRatio: childAspectRatio,
        children: [
          for (var i = 0; i < items.length; i++)
            _IconGridTile(
              item: items[i],
              count: countOf(i),
              isSelected: i == selectedIndex,
              onTap: onSelected == null ? null : () => onSelected!(i),
            ),
        ],
      ),
    );
  }
}

/// 1 ô trong lưới: icon + badge số lượng + nhãn.
class _IconGridTile extends StatelessWidget {
  const _IconGridTile({
    required this.item,
    required this.count,
    required this.isSelected,
    this.onTap,
  });

  final IconGridItem item;
  final int count;
  final bool isSelected;
  final VoidCallback? onTap;

  /// Kích thước vùng chứa icon.
  static const double _iconBoxSize = 30;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryERP.withValues(alpha: 0.08)
              : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primaryERP : AppColors.borderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: _iconBoxSize,
                  height: _iconBoxSize,
                  child: item.imageUrl != null
                      ? Image.asset(
                          item.imageUrl!,
                          width: _iconBoxSize,
                          height: _iconBoxSize,
                          fit: BoxFit.contain,
                        )
                      : Icon(
                          item.icon,
                          color: AppColors.primaryERP,
                          size: _iconBoxSize,
                        ),
                ),
                if (count > 0)
                  Positioned(
                    top: -8,
                    right: -10,
                    child: _IconGridBadge(count: count),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.2,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppColors.heading : AppColors.gray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge số lượng trên góc trên-phải của icon.
///
/// - Tự ẩn khi [count] <= 0.
/// - [count] > 99 → hiển thị `99+`.
class _IconGridBadge extends StatelessWidget {
  const _IconGridBadge({required this.count});

  /// Số lượng hiển thị trên badge.
  final int count;

  /// Chiều cao badge.
  static const double height = 16;

  @override
  Widget build(BuildContext context) {
    final label = count > 99 ? '99+' : '$count';

    return Container(
      constraints: const BoxConstraints(minWidth: 16),
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.stateErrorColor,
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: const TextStyle(
          fontSize: 9.5,
          height: 1,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
