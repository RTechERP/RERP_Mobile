import 'package:flutter/material.dart';
import 'package:rtc_erp/common/widgets/form/form_left_border_card.dart';

/// Khung card dùng chung cho card Giải pháp / Phiên bản.
///
/// Gom toàn bộ form hiển thị của card vào 1 widget để 2 tab cùng layout:
/// - Tầng 1: pill trạng thái (tuỳ chọn).
/// - Tầng 2: mã (tuỳ chọn) + tên (tuỳ chọn).
/// - Tầng 3: các khối nội dung.
/// - Tầng cuối: chân card (tuỳ chọn).
class McInfoCard extends StatelessWidget {
  const McInfoCard({
    super.key,
    required this.accentColor,
    this.statusPills = const [],
    this.code,
    this.codeStyle,
    this.highlightCode = false,
    this.subtitle,
    this.footer,
    this.onTap,
    required this.contentBlocks,
  });

  /// Màu viền trái + màu nhấn cho mã.
  final Color accentColor;

  /// Các pill trạng thái ở tầng 1.
  final List<Widget> statusPills;

  /// Mã hiển thị ở tầng 2.
  final String? code;

  /// Style tuỳ biến cho mã (mặc định dùng màu nhấn).
  final TextStyle? codeStyle;

  /// true → bọc mã trong chip nền nhạt theo màu nhấn (highlight).
  final bool highlightCode;

  /// Tên / tiêu đề phụ dưới mã.
  final String? subtitle;

  /// Nội dung các khối mô tả ở tầng 3.
  final List<Widget> contentBlocks;

  /// Chân card ở tầng cuối.
  final Widget? footer;

  /// Callback khi tap vào card.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasPills = statusPills.isNotEmpty;
    final hasTitle = (code ?? '').isNotEmpty || (subtitle ?? '').isNotEmpty;

    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tầng 1: pill trạng thái.
        if (hasPills) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: statusPills,
          ),
          const SizedBox(height: 10),
        ],

        // Tầng 2: mã + tên.
        if (hasTitle) ...[
          if ((code ?? '').isNotEmpty)
            if (highlightCode)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.32),
                  ),
                ),
                child: Text(
                  code!,
                  style:
                      codeStyle ??
                      TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: accentColor,
                        height: 1.2,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              Text(
                code!,
                style:
                    codeStyle ??
                    TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: accentColor,
                      height: 1.2,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          if ((subtitle ?? '').isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF79808F),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 10),
        ],

        // Tầng 3: khối nội dung.
        // Khối đầu tiên cách tầng 2 12px, các khối sau cách nhau 10px.
        for (int i = 0; i < contentBlocks.length; i++) ...[
          SizedBox(height: i == 0 ? 12 : 10),
          contentBlocks[i],
        ],

        // Tầng cuối: chân card.
        if (footer != null) ...[const SizedBox(height: 12), footer!],
      ],
    );

    // Bọc ngoài để hỗ trợ tap khi có callback.
    if (onTap != null) {
      content = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: content,
      );
    }

    return FormLeftBorderCard(
      borderColor: accentColor,
      backgroundColor: Colors.white,
      borderWidth: 4,
      borderRadius: const BorderRadius.all(Radius.circular(14)),
      padding: const EdgeInsets.fromLTRB(14, 12, 13, 13),
      child: content,
    );
  }
}
