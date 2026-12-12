import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Brand gradient primary CTA button matching MercatoX web auth buttons.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final IconData? leadingIcon;
  final Gradient? gradient;
  final Color? shadowColor;
  final bool isLoading;
  final double height;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.leadingIcon,
    this.gradient,
    this.shadowColor,
    this.isLoading = false,
    this.height = 46,
  });

  @override
  Widget build(BuildContext context) {
    final activeGradient = gradient ?? AppColors.primaryCtaGradient;
    final activeShadow = (shadowColor ?? AppColors.brandPrimaryLight).withValues(
      alpha: 0.28,
    );

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        gradient: onPressed == null
            ? LinearGradient(
                colors: [
                  activeGradient.colors.first.withValues(alpha: 0.5),
                  activeGradient.colors.last.withValues(alpha: 0.5),
                ],
              )
            : activeGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: onPressed == null
            ? null
            : [
                BoxShadow(
                  color: activeShadow,
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.textPrimary,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (leadingIcon != null) ...[
                        Icon(leadingIcon, size: 16, color: AppColors.textPrimary),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          label,
                          style: AppTextStyles.buttonText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (trailingIcon != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          trailingIcon,
                          size: 16,
                          color: AppColors.textPrimary,
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
