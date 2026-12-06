import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Bottom sheet bộ lọc danh sách lịch sử mượn.
///
/// Gồm: ô tìm kiếm theo từ khoá và choice group chọn trạng thái phiếu
/// (Đang mượn / Đăng ký trả) — chọn được nhiều trạng thái.
class BorrowHistoryFilterSheet extends StatefulWidget {
  const BorrowHistoryFilterSheet({
    super.key,
    required this.initialKeyword,
    required this.initialStatuses,
    required this.onApply,
  });

  /// Từ khoá đang tìm kiếm.
  final String initialKeyword;

  /// Các trạng thái phiếu đang lọc.
  final List<int> initialStatuses;

  /// Áp dụng bộ lọc.
  final void Function({required String keyword, required List<int> statuses})
  onApply;

  /// Mở sheet bộ lọc.
  static Future<void> show(
    BuildContext context, {
    required String initialKeyword,
    required List<int> initialStatuses,
    required void Function({
      required String keyword,
      required List<int> statuses,
    })
    onApply,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BorrowHistoryFilterSheet(
        initialKeyword: initialKeyword,
        initialStatuses: initialStatuses,
        onApply: onApply,
      ),
    );
  }

  @override
  State<BorrowHistoryFilterSheet> createState() =>
      _BorrowHistoryFilterSheetState();
}

class _BorrowHistoryFilterSheetState extends State<BorrowHistoryFilterSheet> {
  late final TextEditingController _keywordController;
  late final Set<int> _statuses;

  /// Danh sách trạng thái phiếu có thể chọn.
  static const List<({int value, String label})> _statusOptions = [
    (value: 1, label: 'Đang mượn'),
    (value: 4, label: 'Đăng ký trả'),
  ];

  @override
  void initState() {
    super.initState();
    _keywordController = TextEditingController(text: widget.initialKeyword);
    _statuses = widget.initialStatuses.toSet();
  }

  @override
  void dispose() {
    _keywordController.dispose();
    super.dispose();
  }

  /// Bật / tắt một trạng thái phiếu trong bộ lọc.
  void _toggleStatus(int value) {
    setState(() {
      if (_statuses.contains(value)) {
        _statuses.remove(value);
      } else {
        _statuses.add(value);
      }
    });
  }

  /// Áp dụng bộ lọc và đóng sheet.
  void _apply() {
    widget.onApply(
      keyword: _keywordController.text.trim(),
      statuses: _statuses.toList(),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    /// Chiều cao bàn phím — dùng để đẩy sheet lên trên bàn phím.
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = (MediaQuery.of(context).size.height - bottomInset) * 0.85;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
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
                'Bộ lọc lịch sử mượn',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.heading,
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  children: [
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
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Mã SP, tên SP, mã QR, serial...',
                        hintStyle: const TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.gray,
                          size: 20,
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: AppColors.background,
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
                    const SizedBox(height: 20),

                    /// ===== TRẠNG THÁI PHIẾU =====
                    const Text(
                      'Trạng thái',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.heading,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _statusOptions
                          .map(
                            (option) => _StatusChip(
                              label: option.label,
                              isSelected: _statuses.contains(option.value),
                              onTap: () => _toggleStatus(option.value),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          widget.onApply(keyword: '', statuses: const [1]);
                          context.pop();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryERP,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: AppColors.primaryERP),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Xóa lọc',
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
      ),
    );
  }
}

/// Chip chọn / bỏ chọn một trạng thái phiếu (chọn được nhiều).
class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryERP.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryERP
                : Colors.grey.withValues(alpha: 0.25),
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? AppColors.primaryERP : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}
