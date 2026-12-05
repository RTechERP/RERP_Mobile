import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Ô quét / nhập tay 1 mã QR — bố cục 1 dòng gọn.
///
/// Gồm 2 nút icon nhỏ: camera (quét) và bàn phím (nhập tay).
class BorrowReturnScanField extends StatelessWidget {
  const BorrowReturnScanField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.onScan,
    required this.onManualInput,
    this.isDone = false,
    this.errorText,
    this.doneText,
  });

  /// Nhãn của phần quét.
  final String label;

  /// Gợi ý trong ô nhập tay.
  final String hint;

  /// Icon đại diện cho phần quét.
  final IconData icon;

  /// Bấm nút quét.
  final VoidCallback onScan;

  /// Bấm nút nhập tay.
  final VoidCallback onManualInput;

  /// Đã quét xong phần này hay chưa.
  final bool isDone;

  /// Lỗi hiển thị dưới ô (vd. mã không khớp).
  final String? errorText;

  /// Nội dung đã quét (hiển thị khi hoàn tất).
  final String? doneText;

  @override
  Widget build(BuildContext context) {
    final hasError = (errorText ?? '').isNotEmpty;
    final value = isDone ? (doneText ?? '').trim() : '';

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: hasError
              ? AppColors.stateErrorColor.withValues(alpha: 0.5)
              : (isDone
                    ? AppColors.stateSuccessColor.withValues(alpha: 0.4)
                    : AppColors.borderColor),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isDone ? Icons.check_circle : icon,
                size: 15,
                color: isDone ? AppColors.stateSuccessColor : AppColors.gray,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isDone ? AppColors.stateSuccessColor : AppColors.heading,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  value.isEmpty ? 'Chờ quét' : value,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: value.isEmpty ? AppColors.disableText : AppColors.enableText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
              ),
              const SizedBox(width: 6),
              _IconAction(
                icon: Icons.qr_code_scanner_rounded,
                tooltip: 'Quét',
                isDone: isDone,
                onTap: onScan,
              ),
              const SizedBox(width: 6),
              _IconAction(
                icon: Icons.keyboard_alt_outlined,
                tooltip: 'Nhập tay',
                isDone: isDone,
                onTap: onManualInput,
              ),
            ],
          ),
          if (hasError) ...[
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left: 21),
              child: Text(
                errorText!,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.stateErrorColor,
                  height: 1.25,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Nút icon nhỏ cho quét / nhập tay.
class _IconAction extends StatelessWidget {
  const _IconAction({
    required this.icon,
    required this.tooltip,
    required this.isDone,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool isDone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isDone ? AppColors.stateSuccessColor : AppColors.primaryERP;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
        ),
      ),
    );
  }
}

/// Dialog nhập tay mã QR.
///
/// Trả về chuỗi đã nhập qua `Navigator.pop`.
class BorrowReturnManualInputDialog extends StatefulWidget {
  const BorrowReturnManualInputDialog({
    super.key,
    required this.title,
    required this.hint,
    this.helperText,
  });

  /// Tiêu đề dialog.
  final String title;

  /// Gợi ý trong ô nhập.
  final String hint;

  /// Gợi ý bổ sung dưới ô nhập.
  final String? helperText;

  /// Mở dialog nhập tay mã QR.
  static Future<String?> show(
    BuildContext context, {
    required String title,
    required String hint,
    String? helperText,
  }) {
    return showDialog<String>(
      context: context,
      builder: (_) => BorrowReturnManualInputDialog(
        title: title,
        hint: hint,
        helperText: helperText,
      ),
    );
  }

  @override
  State<BorrowReturnManualInputDialog> createState() =>
      _BorrowReturnManualInputDialogState();
}

class _BorrowReturnManualInputDialogState
    extends State<BorrowReturnManualInputDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Xác nhận giá trị đã nhập.
  void _submit() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        widget.title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp(r'\s')),
            ],
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              hintText: widget.hint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          if ((widget.helperText ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              widget.helperText!,
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.gray,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Huỷ'),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryERP,
            elevation: 0,
          ),
          child: const Text('Xác nhận'),
        ),
      ],
    );
  }
}
