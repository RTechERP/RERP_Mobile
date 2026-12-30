import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Hiển thị danh sách mã dự án chưa xuất của một sản phẩm dạng chip.
///
/// Một sản phẩm có thể thuộc nhiều dự án (MD mục 3.1.1): field
/// `ProjectCodeUnexported` nối các mã bằng `", "`. Hiển thị dạng chuỗi dài
/// sẽ đẩy card cao bất thường và khó quét, nên tách từng mã thành một chip
/// và để [Wrap] tự xếp xuống dòng theo bề rộng sẵn có — 1 mã thì 1 chip
/// nằm gọn trên một dòng, nhiều mã thì tự giãn nhiều dòng.
class InventoryCheckSaleProjectChips extends StatelessWidget {
  const InventoryCheckSaleProjectChips({
    super.key,
    required this.codes,
    this.compact = false,
  });

  /// Danh sách mã dự án (mỗi phần tử là 1 mã, đã tách dấu phẩy).
  final List<String> codes;

  /// `true` cho card danh sách (chữ nhỏ hơn); `false` cho sheet chi tiết.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (codes.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final code in codes) _ProjectChip(code: code, compact: compact),
      ],
    );
  }
}

/// Một chip mã dự án.
class _ProjectChip extends StatelessWidget {
  const _ProjectChip({required this.code, required this.compact});

  /// Mã dự án hiển thị trong chip.
  final String code;

  /// Đang hiển thị ở dạng thu gọn (card) hay đầy đủ (sheet) hay không.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.secondaryERP;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 7 : 9,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.folder_open_outlined,
            size: compact ? 11 : 12,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            code,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w700,
              color: AppColors.enableText,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
