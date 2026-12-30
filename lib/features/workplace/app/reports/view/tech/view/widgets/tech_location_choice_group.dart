import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

/// Nhóm lựa chọn "Địa điểm làm việc" riêng cho báo cáo Tech.
///
/// Khác với `FormChoiceGroup` dùng chung (không sửa file dùng chung theo
/// yêu cầu): widget này KHÔNG tự chọn option đầu tiên khi chưa có giá trị,
/// để form tạo mới bắt đầu ở trạng thái chưa chọn địa điểm. Hỗ trợ
/// `isRequired`: chưa chọn sẽ hiện lỗi dưới nhóm lựa chọn khi form validate
/// hoặc khi màn hình set [showError]; chọn lại hợp lệ thì lỗi tự ẩn.
class TechLocationChoiceGroup extends StatelessWidget {
  /// Tên field trong FormBuilder (vd `location_type`).
  final String name;

  /// Nhãn hiển thị phía trên nhóm lựa chọn.
  final String label;

  /// Icon cạnh nhãn.
  final IconData icon;

  /// Danh sách lựa chọn (value trùng label hiển thị).
  final List<String> options;

  /// Giá trị ban đầu. `null` = chưa chọn, không tự chọn mặc định.
  final String? initialValue;

  /// Bắt buộc chọn — hiện dấu `*` và validate khi rỗng.
  final bool isRequired;

  /// Ép hiển thị lỗi ngay cả khi validator của FormBuilder chưa chạy.
  final bool showError;

  /// Màu nền/viền khi option được chọn.
  final Color selectedColor;

  /// Số cột hiển thị.
  final int columns;

  /// Callback khi người dùng chọn một địa điểm.
  final ValueChanged<String?>? onChanged;

  const TechLocationChoiceGroup({
    super.key,
    required this.name,
    required this.label,
    required this.icon,
    required this.options,
    this.initialValue,
    this.isRequired = false,
    this.showError = false,
    required this.selectedColor,
    this.columns = 2,
    this.onChanged,
  });

  /// Validator hiệu lực: bắt buộc chọn khi [isRequired].
  String? _validate(String? value) {
    if (isRequired && (value == null || value.trim().isEmpty)) {
      return 'Vui lòng chọn địa điểm làm việc';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Theme.of(context).primaryColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            if (isRequired)
              Text(
                ' *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.red.shade700,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        FormBuilderField<String>(
          name: name,
          initialValue: initialValue,
          validator: _validate,
          autovalidateMode: AutovalidateMode.disabled,
          onChanged: onChanged,
          builder: (field) {
            final displayValue = field.value ?? initialValue;
            // Đã chọn hợp lệ thì ẩn lỗi ngay, kể cả `field.errorText` cũ
            // từ lần `saveAndValidate()` trước (autovalidateMode disabled
            // nên didChange không tự validate lại để xoá lỗi).
            final hasValue =
                displayValue != null && displayValue.trim().isNotEmpty;
            final errorText = hasValue
                ? null
                : field.errorText ??
                      (showError && isRequired
                          ? _validate(displayValue)
                          : null);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildChips(displayValue, (value) {
                  field.didChange(value);
                  // Validate lại để xoá errorText nội bộ của field.
                  field.validate();
                }),
                if (errorText != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    errorText,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  /// Dựng lưới chip lựa chọn [columns] cột, chip khớp [displayValue] được chọn.
  Widget _buildChips(String? displayValue, ValueChanged<String?> onSelect) {
    final rows = <Widget>[];
    for (int i = 0; i < options.length; i += columns) {
      final rowChildren = <Widget>[];
      for (int c = 0; c < columns; c++) {
        if (c > 0) rowChildren.add(const SizedBox(width: 8));
        final idx = i + c;
        if (idx < options.length) {
          final option = options[idx];
          final isSelected = displayValue == option;
          rowChildren.add(
            Expanded(
              child: GestureDetector(
                onTap: () => onSelect(option),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? selectedColor.withValues(alpha: 0.1)
                        : Colors.grey.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? selectedColor
                          : Colors.grey.withValues(alpha: 0.25),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    option,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: isSelected
                          ? selectedColor
                          : Colors.grey.shade700,
                    ),
                  ),
                ),
              ),
            ),
          );
        } else {
          rowChildren.add(const Expanded(child: SizedBox.shrink()));
        }
      }
      rows.add(Row(children: rowChildren));
      if (i + columns < options.length) rows.add(const SizedBox(height: 8));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}
