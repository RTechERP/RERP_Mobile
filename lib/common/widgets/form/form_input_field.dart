import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../app_theme/index.dart';
import '../../utils/formatter/no_spaces_input_formatter.dart';
import 'form_input_decoration.dart';

class FormInputField extends StatefulWidget {
  final String nameForm;
  final String nameTextField;

  final String label;
  final IconData icon;

  final TextInputType? keyboardType;
  final FocusNode? focusNode;

  final bool obscureText;
  final TextInputAction textInputAction;

  /// Hiển thị icon mắt để ẩn/hiện mật khẩu (chỉ áp dụng khi [obscureText] = true).
  final bool enableVisibilityToggle;

  /// Chặn nhập dấu cách (khoảng trắng) — ký tự space bị loại bỏ ngay khi gõ/dán.
  final bool preventSpaces;

  final FormFieldValidator<String>? validator;
  final ValueChanged<String?>? onSubmitted;

  /// Callback khi người dùng tap ra ngoài vùng của field.
  ///
  /// Mặc định Flutter không unfocus khi tap ra ngoài trên mobile → bàn phím
  /// không đóng. Truyền callback (VD gọi `focusNode.unfocus()`) để đóng bàn phím.
  final TapRegionCallback? onTapOutside;

  final int? maxLines;

  final bool enabled;
  final bool readOnly;
  final bool isRequired;

  final VoidCallback? onTap;

  final TextEditingController? controller;

  final String? initialValue;

  final ValueChanged<String?>? onChanged;

  final ValueChanged<FormFieldState<String>>? onFieldCreated;

  final AutovalidateMode autovalidateMode;

  /// Khi true → maxLines = null, TextField tự mở rộng theo nội dung.
  final bool autoExpand;

  /// Giới hạn số ký tự. Hiển thị counter bên dưới field khi có giá trị.
  final int? maxLength;

  /// Widget hiển thị ở cuối field (ví dụ: nút X để clear).
  final Widget? suffixIcon;

  /// Formatter áp dụng cho input — ví dụ: `ThousandsInputFormatter` để
  /// format số tiền "x.xxx.xxx VNĐ" ngay khi user gõ, tránh phải set
  /// controller trong `onChanged` (gây StackOverflow do FormBuilder
  /// lặp vô hạn giữa `didChange` ↔ `notifyListeners`).
  final List<TextInputFormatter>? inputFormatters;

  const FormInputField({
    super.key,
    required this.nameForm,
    required this.nameTextField,
    required this.label,
    required this.icon,
    this.keyboardType,
    this.focusNode,
    this.obscureText = false,
    this.enableVisibilityToggle = false,
    this.preventSpaces = false,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.onSubmitted,
    this.onTapOutside,
    this.maxLines,
    this.enabled = true,
    this.readOnly = false,
    this.isRequired = false,
    this.onTap,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.onFieldCreated,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.autoExpand = false,
    this.maxLength,
    this.suffixIcon,
    this.inputFormatters,
  });

  @override
  State<FormInputField> createState() => _FormInputFieldState();
}

class _FormInputFieldState extends State<FormInputField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;

  /// Trạng thái hiển thị mật khẩu (chỉ dùng khi bật icon mắt).
  bool _isPasswordVisible = false;

  TextEditingController get _effectiveController {
    return widget.controller ??
        (_internalController ??= TextEditingController());
  }

  FocusNode get _effectiveFocusNode {
    return widget.focusNode ?? (_internalFocusNode ??= FocusNode());
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController?.dispose();
    }
    _internalFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<String>(
      name: widget.nameForm,
      initialValue: widget.initialValue ?? (widget.controller?.text.isNotEmpty == true ? widget.controller!.text : null),
      validator: widget.validator,
      enabled: widget.enabled,
      autovalidateMode: widget.autovalidateMode,
      focusNode: _effectiveFocusNode,
      builder: (field) {
        widget.onFieldCreated?.call(field);

        // Không trim khi đồng bộ controller — trim làm mất space đang gõ (kéo ngược con trỏ).
        final rawValue = field.value ?? '';

        final showError = field.hasError;
        final isObscured = widget.obscureText && !_isPasswordVisible;
        final effectiveMaxLines = widget.obscureText
            ? 1
            : (widget.autoExpand ? null : (widget.maxLines ?? 1));

        /// Formatter chặn khoảng trắng được ghép vào danh sách formatter của field.
        final effectiveFormatters = <TextInputFormatter>[
          if (widget.preventSpaces) NoSpacesInputFormatter(),
          ...?widget.inputFormatters,
        ];

        final controller = _effectiveController;
        final fNode = _effectiveFocusNode;

        /// Sync giữa field value và controller:
        /// - External controller (widget.controller != null): controller là source-of-truth
        ///   → sync controller -> field (tránh ghi đè giá trị sẵn có trong controller).
        /// - Internal controller: field value là source-of-truth (bottomsheet / initialValue)
        ///   → sync field -> controller.
        if (widget.controller != null) {
          // External controller → sync controller -> field
          if (controller.text != rawValue && controller.text.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              field.didChange(controller.text);
            });
          }
        } else {
          // Internal controller → sync field -> controller
          if (controller.text != rawValue) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              controller.text = rawValue;
            });
          }
        }

        return FormBuilderTextField(
          name: widget.nameTextField,
          controller: controller,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          onTapOutside: widget.onTapOutside,
          enabled: widget.enabled,
          focusNode: fNode,
          obscureText: isObscured,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          inputFormatters: effectiveFormatters,
          validator: widget.validator,
          autovalidateMode: widget.autovalidateMode,
          onSubmitted: widget.onSubmitted,
          maxLines: effectiveMaxLines,
          maxLength: widget.maxLength,
          decoration: formInputDecoration(
            context,
            label: widget.label,
            icon: widget.icon,
            hasError: showError,
            errorText: field.errorText,
            isRequired: widget.isRequired,
            suffixIcon: widget.enableVisibilityToggle && widget.obscureText
                ? IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: showError ? Colors.redAccent : AppColors.hintText,
                    ),
                    tooltip: _isPasswordVisible
                        ? 'Ẩn mật khẩu'
                        : 'Hiện mật khẩu',
                    onPressed: () {
                      setState(() => _isPasswordVisible = !_isPasswordVisible);
                    },
                  )
                : widget.suffixIcon,
          ),
          onChanged: (v) {
            field.didChange(v);
            widget.onChanged?.call(v);
          },
        );
      },
    );
  }
}