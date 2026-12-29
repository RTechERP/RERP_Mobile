import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Ô quét / nhập tay mã QR — bố cục gọn, 1 dòng.
///
/// Gồm 2 nút icon + chữ: quét (camera) và nhập tay (bàn phím).
class BorrowReturnScanField extends StatelessWidget {
  const BorrowReturnScanField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.onScan,
    required this.onManualInput,
    this.isDone = false,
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

  /// Nội dung đã quét (hiển thị khi hoàn tất).
  final String? doneText;

  @override
  Widget build(BuildContext context) {
    final value = isDone ? (doneText ?? '').trim() : '';

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: AppColors.borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 15,
            color: AppColors.gray,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.heading,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value.isEmpty ? 'Chờ quét' : value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: value.isEmpty
                    ? AppColors.disableText
                    : AppColors.enableText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(width: 6),
          _TextAction(
            icon: Icons.qr_code_scanner_rounded,
            text: 'Quét QR',
            onTap: onScan,
          ),
          const SizedBox(width: 6),
          _TextAction(
            icon: Icons.keyboard_alt_outlined,
            text: 'Nhập tay',
            onTap: onManualInput,
          ),
        ],
      ),
    );
  }
}

/// Nút nhỏ có icon + chữ cho quét / nhập tay.
class _TextAction extends StatelessWidget {
  const _TextAction({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const color = AppColors.primaryERP;

    return Material(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 5),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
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
