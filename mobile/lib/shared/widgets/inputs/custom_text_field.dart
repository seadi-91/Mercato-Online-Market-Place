import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Styled input field mirroring the MercatoX dark glassmorphic web inputs.
class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String? hintText;
  final bool isRequired;
  final String? optionalLabel;
  final Widget? trailingLabelWidget;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final String? errorText;
  final Color focusBorderColor;
  final Color? overrideBorderColor;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    this.hintText,
    this.isRequired = false,
    this.optionalLabel,
    this.trailingLabelWidget,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.inputFormatters,
    this.maxLength,
    this.errorText,
    this.focusBorderColor = AppColors.brandPrimaryLight,
    this.overrideBorderColor,
    this.onChanged,
    this.onEditingComplete,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: RichText(
                    text: TextSpan(
                      text: label,
                      style: AppTextStyles.label,
                      children: [
                        if (isRequired)
                          const TextSpan(
                            text: ' *',
                            style: TextStyle(color: AppColors.errorLight),
                          ),
                        if (optionalLabel != null)
                          TextSpan(
                            text: ' ($optionalLabel)',
                            style: const TextStyle(
                              color: AppColors.textSubtle,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                ?trailingLabelWidget,
              ],
            ),
          ),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w400,
          ),
          cursorColor: focusBorderColor,
          decoration: InputDecoration(
            counterText: '',
            hintText: hintText,
            hintStyle: const TextStyle(
              color: AppColors.textSubtle,
              fontSize: 12.5,
            ),
            filled: true,
            fillColor: AppColors.inputBg,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: prefixIcon != null ? 0 : 12,
              vertical: 12,
            ),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, size: 17, color: AppColors.textMuted)
                : null,
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError
                    ? AppColors.error.withValues(alpha: 0.7)
                    : (overrideBorderColor ?? AppColors.borderDefault),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : focusBorderColor,
                width: 1.4,
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 13,
                  color: AppColors.errorLight,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    errorText!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.errorLight,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
