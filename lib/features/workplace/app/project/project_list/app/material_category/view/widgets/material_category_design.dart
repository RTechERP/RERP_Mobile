import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Bộ design token dùng chung cho module Danh mục vật tư.
///
/// Gom màu bề mặt, bo góc và shadow để 3 tab (Giải pháp / Phiên bản /
/// Vật tư) trông đồng nhất và dễ bảo trì.
class McSurface {
  const McSurface._();

  /// Nền nền chung của màn hình.
  static const Color page = Color(0xFFF5F6FA);

  /// Nền card.
  static const Color card = Colors.white;

  /// Viền mảnh (chỉ dùng cho khối con, không dùng cho card chính).
  static const Color border = Color(0xFFEDEFF5);

  /// Màu chữ chính.
  static const Color textMain = Color(0xFF1B2130);

  /// Màu chữ phụ.
  static const Color textSub = Color(0xFF79808F);

  /// Màu nhấn (hành động chính).
  static const Color accent = Color(0xFFEE4623);

  /// Bo góc card.
  static const double radius = 18;

  /// Bo góc nhỏ (chip, badge).
  static const double radiusSm = 10;

  /// Shadow mềm cho card.
  static const List<BoxShadow> shadowSoft = [
    BoxShadow(color: Color(0x0A101828), blurRadius: 10, offset: Offset(0, 4)),
  ];
}

/// Card trắng dùng chung: bo góc lớn, shadow mềm, KHÔNG viền kép.
///
/// [accentBar] = true để thêm dải màu nhấn dọc bên trái (dùng cho node cha).
class McCard extends StatelessWidget {
  const McCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(14),
    this.borderColor,
    this.backgroundColor,
    this.radius = McSurface.radius,
    this.shadow = McSurface.shadowSoft,
    this.accentBar,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final Color? backgroundColor;
  final double radius;
  final List<BoxShadow> shadow;

  /// Màu dải nhấn bên trái. `null` → không có dải.
  final Color? accentBar;

  @override
  Widget build(BuildContext context) {
    final bar = accentBar;
    final radiusBorder = BorderRadius.circular(radius);

    Widget content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? McSurface.card,
        borderRadius: radiusBorder,
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: child,
    );

    if (bar != null) {
      // Dải nhấn được vẽ bằng Stack + Positioned để chiều cao tự co theo
      // nội dung (Row + stretch sẽ lỗi trong ListView vì height không giới hạn).
      content = Container(
        decoration: BoxDecoration(
          borderRadius: radiusBorder,
          boxShadow: shadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            content,
            // Dải nhấn vẽ sau nội dung để không bị nền card che mất.
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 4,
              child: ColoredBox(color: bar),
            ),
          ],
        ),
      );
    } else {
      content = Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? McSurface.card,
          borderRadius: radiusBorder,
          border: borderColor != null ? Border.all(color: borderColor!) : null,
          boxShadow: shadow,
        ),
        child: content,
      );
    }

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      borderRadius: radiusBorder,
      child: InkWell(borderRadius: radiusBorder, onTap: onTap, child: content),
    );
  }
}

/// Chip thông tin dạng inline: icon nhỏ + label + value.
///
/// Dùng để gom thông tin của card vào 1 dòng gọn thay vì nhiều khối
/// có viền kép.
class McInfoChip extends StatelessWidget {
  const McInfoChip({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final c = valueColor ?? McSurface.textMain;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      constraints: const BoxConstraints(maxWidth: 220),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FA),
        borderRadius: BorderRadius.circular(McSurface.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: iconColor ?? c.withValues(alpha: 0.75)),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: McSurface.textSub,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                color: c,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Lưới thông tin dạng label/value — dùng thay cho nhiều chip rời rạc.
///
/// Mỗi ô là một cặp [label] + [value] nằm trong khung nền nhạt, chia đều
/// theo số cột. Giá trị dài sẽ được cắt gọn 1 dòng.
class McInfoGrid extends StatelessWidget {
  const McInfoGrid({super.key, required this.items, this.columns = 2});

  /// Các cặp thông tin cần hiển thị.
  final List<McInfoEntry> items;

  /// Số cột trên mỗi hàng.
  final int columns;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int row = 0; row * columns < items.length; row++) ...[
          if (row > 0) const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int col = 0; col < columns; col++) ...[
                if (col > 0) const SizedBox(width: 8),
                Expanded(
                  child: row * columns + col < items.length
                      ? _InfoGridCell(entry: items[row * columns + col])
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

/// Một ô thông tin trong [McInfoGrid].
class McInfoEntry {
  const McInfoEntry({
    required this.label,
    required this.value,
    this.icon,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData? icon;
  final Color? valueColor;
}

class _InfoGridCell extends StatelessWidget {
  const _InfoGridCell({required this.entry});

  final McInfoEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FB),
        borderRadius: BorderRadius.circular(McSurface.radiusSm),
      ),
      child: Row(
        children: [
          if (entry.icon != null) ...[
            Icon(entry.icon, size: 12, color: McSurface.textSub),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  entry.label,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: McSurface.textSub,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: entry.valueColor ?? McSurface.textMain,
                    height: 1.25,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Cell giá trị dạng cột (label trên, value dưới) — không viền.
class McValueCell extends StatelessWidget {
  const McValueCell({
    super.key,
    required this.label,
    required this.value,
    this.valueColor = McSurface.textMain,
    this.icon,
  });

  final String label;
  final String value;
  final Color valueColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 12, color: McSurface.textSub),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: McSurface.textSub,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: valueColor,
            height: 1.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

/// Badge số lượng nhỏ, bo tròn.
class McCountBadge extends StatelessWidget {
  const McCountBadge({
    super.key,
    required this.count,
    this.color,
    this.onDark = false,
  });

  final int count;
  final Color? color;

  /// Nền sáng → dùng chữ trắng (trên pill màu đậm).
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final c = color ?? McSurface.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.white.withValues(alpha: 0.28)
            : c.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: onDark ? Colors.white : c,
          height: 1.2,
        ),
      ),
    );
  }
}

/// Pill trạng thái có màu nền nhạt + viền nhạt.
class McStatusPill extends StatelessWidget {
  const McStatusPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.dense = false,
  });

  final String label;
  final Color color;
  final IconData? icon;

  /// Thu gọn padding (dùng cho chip nhỏ trong card vật tư).
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 7 : 9,
        vertical: dense ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: dense ? 11 : 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: dense ? 10.5 : 11,
              fontWeight: FontWeight.w600,
              color: color,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Segmented control chia nhóm con, mỗi mục kèm badge số lượng.
///
/// Đồng bộ với TabBar chính (Giải pháp - Phiên bản - Vật tư): nền xám nhạt,
/// một pill màu trượt theo mục đang chọn, chữ/icon màu trắng khi chọn.
class McSegmentedTabs extends StatelessWidget {
  const McSegmentedTabs({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
  });

  /// Danh sách mục con. Mỗi mục gồm nhãn, số lượng và màu nhấn riêng.
  final List<McSegmentItem> items;

  /// Index mục đang chọn.
  final int selectedIndex;

  /// Callback khi user chọn mục khác.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final safeIndex = selectedIndex.clamp(0, items.length - 1);
    final activeColor = items[safeIndex].color;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEFF4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segmentWidth = constraints.maxWidth / items.length;

          return Stack(
            children: [
              // Pill màu trượt theo mục đang chọn.
              AnimatedPositioned(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                left: segmentWidth * safeIndex,
                top: 0,
                bottom: 0,
                width: segmentWidth,
                child: TweenAnimationBuilder<Color?>(
                  tween: ColorTween(end: activeColor),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  builder: (context, color, child) => Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: (color ?? activeColor).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (int i = 0; i < items.length; i++)
                    Expanded(
                      child: _SegmentButton(
                        item: items[i],
                        selected: i == safeIndex,
                        onTap: () => onChanged(i),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Một mục trong [McSegmentedTabs].
class McSegmentItem {
  const McSegmentItem({
    required this.label,
    required this.count,
    this.color = McSurface.accent,
    this.icon,
  });

  final String label;
  final int count;
  final Color color;
  final IconData? icon;
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final McSegmentItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Màu chuyển dần theo trạng thái để chữ/icon không nhảy màu đột ngột.
    final labelColor = Color.lerp(
      McSurface.textSub,
      Colors.white,
      selected ? 1 : 0,
    )!;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Rung nhẹ khi đổi mục để cảm giác phản hồi rõ ràng.
          HapticFeedback.selectionClick();
          onTap();
        },
        borderRadius: BorderRadius.circular(20),
        splashColor: item.color.withValues(alpha: 0.12),
        highlightColor: item.color.withValues(alpha: 0.06),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          style: TextStyle(fontSize: 12.5, color: labelColor, height: 1.2),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (item.icon != null) ...[
                  AnimatedScale(
                    scale: selected ? 1.1 : 1,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    // Icon không kế thừa DefaultTextStyle (bị IconTheme đen ghi đè)
                    // nên phải truyền color tường minh và tự nội suy.
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: selected ? 1 : 0),
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      builder: (context, t, child) => Icon(
                        item.icon,
                        size: 14,
                        color: Color.lerp(McSurface.textSub, Colors.white, t),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                ],
                // FontWeight không animate được bằng TextStyle.lerp nên tự nội suy.
                Flexible(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: selected ? 1 : 0),
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    builder: (context, t, child) => Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.lerp(
                          FontWeight.w600,
                          FontWeight.w700,
                          t,
                        ),
                        color: Color.lerp(McSurface.textSub, Colors.white, t),
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                McCountBadge(
                  count: item.count,
                  color: item.color,
                  onDark: selected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Header nhóm nội dung: icon + tiêu đề + số lượng.
class McSectionHeader extends StatelessWidget {
  const McSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.count,
    this.color = McSurface.accent,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final int? count;
  final Color color;

  /// Mô tả phụ hiển thị sau tiêu đề (ví dụ "REQ-001").
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: McSurface.textMain,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (count != null) ...[
            const SizedBox(width: 6),
            McCountBadge(count: count!, color: color),
          ],
          if (subtitle != null) ...[
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                subtitle!,
                style: const TextStyle(
                  fontSize: 12,
                  color: McSurface.textSub,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Khối nội dung có nhãn dùng chung cho card Giải pháp / Phiên bản.
///
/// Hiển thị icon + nhãn theo màu nhấn ở trên, nội dung mô tả bên dưới.
/// Dùng chung để 2 card có cùng kiểu khung + label.
class McContentBlock extends StatelessWidget {
  const McContentBlock({
    super.key,
    required this.icon,
    required this.label,
    required this.content,
    required this.color,
    this.bordered = false,
  });

  final IconData icon;
  final String label;
  final String content;

  /// Màu nhấn cho icon + label.
  final Color color;

  /// true → thêm viền mảnh quanh khối (dùng cho nội dung phát sinh).
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(McSurface.radiusSm),
        border: bordered
            ? Border.all(color: color.withValues(alpha: 0.25))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: color),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: McSurface.textMain,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty state dùng chung: icon tròn + tiêu đề + gợi ý.
class McEmptyState extends StatelessWidget {
  const McEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.color = McSurface.textSub,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color color;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.08),
              ),
              child: Icon(icon, size: 40, color: color.withValues(alpha: 0.7)),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: McSurface.textMain,
                height: 1.3,
              ),
            ),
            if (subtitle != null && subtitle!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: McSurface.textSub,
                  height: 1.35,
                ),
              ),
            ],
            if (action != null) ...[const SizedBox(height: 18), action!],
          ],
        ),
      ),
    );
  }
}

/// Nhóm label + value dùng trong bottom sheet chi tiết.
class McDetailItem extends StatelessWidget {
  const McDetailItem({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FA),
        borderRadius: BorderRadius.circular(McSurface.radiusSm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: McSurface.textSub),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: McSurface.textSub,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor ?? McSurface.textMain,
              height: 1.25,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// Hàng 2 cột các [McDetailItem].
class McDetailRow extends StatelessWidget {
  const McDetailRow({super.key, required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    // Danh sách rỗng -> không render gì, tránh khoảng trống thừa.
    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((e) => Expanded(child: e)).toList(),
      ),
    );
  }
}

/// Tiêu đề section trong bottom sheet.
class McDetailSection extends StatelessWidget {
  const McDetailSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: McSurface.textSub,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

/// Khung bottom sheet dùng chung (handle + header + nội dung cuộn).
class McBottomSheet extends StatelessWidget {
  const McBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.maxHeightFactor = 0.8,
  });

  final String title;
  final Widget child;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * maxHeightFactor,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E5EC),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 8, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: McSurface.textMain,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: McSurface.textSub,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: McSurface.border),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
