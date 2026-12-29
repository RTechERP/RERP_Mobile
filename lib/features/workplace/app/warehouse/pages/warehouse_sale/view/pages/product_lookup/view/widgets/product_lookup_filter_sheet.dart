import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Bottom sheet bộ lọc của màn tra cứu sản phẩm kho sale.
///
/// Gồm 3 mục:
/// - Vị trí đang chọn (hiển thị đường dẫn, bấm để bỏ chọn).
/// - Tìm kiếm theo từ khoá: lọc theo mã / tên SP, mã mới, hãng.
/// - Công tắc "Bao gồm sản phẩm chưa gán vị trí".
class ProductLookupSaleFilterSheet extends StatefulWidget {
  const ProductLookupSaleFilterSheet({
    super.key,
    required this.locationPath,
    required this.initialKeyword,
    required this.includeUnassigned,
    required this.onApply,
  });

  /// Đường dẫn vị trí đang chọn (`BQMS › Pallet 1`), rỗng = không lọc vị trí.
  final String locationPath;

  /// Từ khoá đang áp dụng.
  final String initialKeyword;

  /// Có lấy cả sản phẩm chưa gán vị trí hay không.
  final bool includeUnassigned;

  /// Áp dụng bộ lọc.
  final void Function({
    required String keyword,
    required bool includeUnassigned,
  })
  onApply;

  /// Mở sheet bộ lọc.
  static Future<void> show(
    BuildContext context, {
    required String locationPath,
    required String initialKeyword,
    required bool includeUnassigned,
    required void Function({
      required String keyword,
      required bool includeUnassigned,
    })
    onApply,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProductLookupSaleFilterSheet(
        locationPath: locationPath,
        initialKeyword: initialKeyword,
        includeUnassigned: includeUnassigned,
        onApply: onApply,
      ),
    );
  }

  @override
  State<ProductLookupSaleFilterSheet> createState() =>
      _ProductLookupSaleFilterSheetState();
}

class _ProductLookupSaleFilterSheetState
    extends State<ProductLookupSaleFilterSheet> {
  late final TextEditingController _keywordController;

  /// Có lấy cả sản phẩm chưa gán vị trí hay không.
  late bool _includeUnassigned;

  @override
  void initState() {
    super.initState();
    _keywordController = TextEditingController(text: widget.initialKeyword);
    _includeUnassigned = widget.includeUnassigned;
  }

  @override
  void dispose() {
    _keywordController.dispose();
    super.dispose();
  }

  /// Áp dụng bộ lọc và đóng sheet.
  void _apply() {
    widget.onApply(
      keyword: _keywordController.text.trim(),
      includeUnassigned: _includeUnassigned,
    );
    Navigator.of(context).pop();
  }

  /// Xoá toàn bộ bộ lọc.
  void _clear() {
    setState(() {
      _keywordController.clear();
      _includeUnassigned = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final hasLocation = widget.locationPath.trim().isNotEmpty;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bộ lọc tra cứu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ===== VỊ TRÍ ĐANG CHỌN =====
                    if (hasLocation) ...[
                      const Text(
                        'Vị trí đang chọn',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.heading,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryERP.withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primaryERP.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.place_outlined,
                              size: 18,
                              color: AppColors.primaryERP,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.locationPath,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryERP,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    /// ===== TỪ KHOÁ =====
                    const Text(
                      'Tìm kiếm theo từ khoá',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.heading,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _keywordController,
                      textInputAction: TextInputAction.search,
                      style: const TextStyle(fontSize: 13.5),
                      decoration: InputDecoration(
                        hintText: 'Mã SP, tên SP, mã mới, hãng...',
                        hintStyle: const TextStyle(
                          color: AppColors.hintText,
                          fontSize: 13.5,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          size: 18,
                          color: AppColors.gray,
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 34,
                          minHeight: 34,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: AppColors.backgroundLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.primaryERP,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    /// ===== BAO GỒM CHƯA GÁN VỊ TRÍ =====
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.help_outline,
                            size: 18,
                            color: AppColors.gray,
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Bao gồm sản phẩm chưa gán vị trí',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.enableText,
                              ),
                            ),
                          ),
                          Switch(
                            value: _includeUnassigned,
                            activeThumbColor: AppColors.primaryERP,
                            onChanged: (value) =>
                                setState(() => _includeUnassigned = value),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16 + bottomInset),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clear,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryERP,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AppColors.primaryERP),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Xoá lọc',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _apply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryERP,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Áp dụng',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
