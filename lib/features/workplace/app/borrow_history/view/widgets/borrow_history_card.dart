import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/widgets/form/form_left_border_card.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/view/widgets/borrow_history_status_chip.dart';

/// Card hiển thị một phiếu mượn sản phẩm trong lịch sử mượn cá nhân.
///
/// Bố cục: 3 chip trạng thái trên cùng → mã + tên sản phẩm → dự án → bảng
/// vị trí (hộp / Modula / trả) → bảng thời gian (mượn / dự kiến trả / trả).
class BorrowHistoryCard extends StatelessWidget {
  const BorrowHistoryCard({
    super.key,
    required this.item,
    this.onTap,
    this.selected = false,
    this.selectionEnabled = false,
    this.onToggleSelection,
  });

  /// Phiếu mượn cần hiển thị.
  final BorrowHistoryItem item;

  /// Bấm vào card → mở menu thao tác.
  final VoidCallback? onTap;

  /// Phiếu đang được chọn để đăng ký trả.
  final bool selected;

  /// Hiển thị checkbox chọn phiếu hay không.
  final bool selectionEnabled;

  /// Bấm checkbox → bật/tắt chọn phiếu.
  final VoidCallback? onToggleSelection;

  /// Màu nhận diện viền trái theo trạng thái phiếu.
  Color get _accent {
    if (item.hasReturned) return AppColors.stateSuccessColor;
    switch (item.statusNew ?? item.status) {
      case 1:
        return AppColors.stateInfoColor;
      case 4:
        return AppColors.stateWarningColor;
      default:
        return AppColors.gray;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Bóng đổ nằm ngoài để FormLeftBorderCard giữ nguyên viền trái + bo góc.
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: FormLeftBorderCard(
        borderColor: _accent,
        backgroundColor: AppColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.all(Radius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// ===== HEADER: CHECKBOX + 3 CHIP TRẠNG THÁI =====
              Row(
                children: [
                  if (selectionEnabled) ...[
                    _SelectionCheckbox(
                      value: selected,
                      onTap: onToggleSelection,
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BorrowHistoryStatusChip(item: item),
                        const SizedBox(height: 10),

                        /// ===== TÊN + MÃ SẢN PHẨM =====
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: _text(item.productCode),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryERP,
                                ),
                              ),
                              const TextSpan(
                                text: ' - ',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.gray,
                                ),
                              ),
                              TextSpan(
                                text: _text(item.productName),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.enableText,
                                  height: 1.25,
                                ),
                              ),
                            ],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Divider(height: 1, color: AppColors.borderColor),
              const SizedBox(height: 10),

              /// ===== DỰ ÁN =====
              _InfoLine(
                icon: Icons.work_outline,
                label: 'Dự án',
                value: _text(item.project),
              ),
              const SizedBox(height: 12),

              /// ===== BẢNG VỊ TRÍ =====
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _MetricCell(
                        label: 'Hộp',
                        value: _text(item.boxLocation),
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Modula',
                        value: _text(item.modulaLocation),
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Trả',
                        value: _text(item.returnLocation),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              /// ===== BẢNG THỜI GIAN =====
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _MetricCell(
                        label: 'Ngày mượn',
                        value: _formatDate(item.dateBorrow),
                        valueColor: AppColors.success,
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Dự kiến trả',
                        value: _formatDate(item.dateReturnExpected),
                        valueColor: AppColors.alert,
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Ngày trả',
                        value: _formatDate(item.dateReturn),
                      ),
                    ),
                  ],
                ),
              ),

              if ((item.note ?? '').trim().isNotEmpty) ...[
                const SizedBox(height: 10),
                _NoteRow(note: item.note!),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Text hiển thị, `--` nếu rỗng.
  static String _text(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }

  /// Format ISO sang `dd/MM/yyyy`; `--` nếu rỗng hoặc sai định dạng.
  static String _formatDate(String? raw) {
    final date = DateTime.tryParse(raw ?? '');
    if (date == null) return '--';
    return DateFormat('dd/MM/yyyy').format(date);
  }
}

/// Dòng thông tin dạng icon + "Nhãn: giá trị".
class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 14, color: AppColors.gray),
        ),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.gray,
            height: 1.25,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.enableText,
              height: 1.25,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Ô số liệu trong bảng: nhãn nhỏ ở trên, giá trị đậm ở dưới.
class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final isEmpty = value == '--';
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            color: AppColors.gray,
            height: 1.1,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: (valueColor != null && !isEmpty)
                ? valueColor
                : AppColors.enableText,
            height: 1.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

/// Đường kẻ dọc giữa các ô số liệu.
class _MetricDivider extends StatelessWidget {
  const _MetricDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: AppColors.borderColor);
  }
}

/// Ô vuông chọn phiếu (checkbox) ở đầu card khi đang chọn để đăng ký trả.
///
/// Kích thước lớn để dễ bấm trên màn hình cảm ứng.
class _SelectionCheckbox extends StatelessWidget {
  const _SelectionCheckbox({required this.value, this.onTap});

  /// Đang chọn hay chưa.
  final bool value;

  /// Bấm để bật/tắt chọn.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: value
              ? AppColors.primaryERP.withValues(alpha: 0.12)
              : AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: value ? AppColors.primaryERP : AppColors.gray,
            width: value ? 2 : 1.5,
          ),
        ),
        child: Icon(
          value ? Icons.check : null,
          size: 16,
          color: AppColors.primaryERP,
        ),
      ),
    );
  }
}

/// Dòng ghi chú của phiếu mượn.
class _NoteRow extends StatelessWidget {
  const _NoteRow({required this.note});

  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.orangeA100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.notes_outlined,
            size: 13,
            color: AppColors.secondaryERP,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              note.trim(),
              style: const TextStyle(
                fontSize: 11.5,
                height: 1.3,
                color: AppColors.enableText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
