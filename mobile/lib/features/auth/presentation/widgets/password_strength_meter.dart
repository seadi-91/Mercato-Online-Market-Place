import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/input_validators.dart';

/// 4-bar password strength meter matching the website Register form.
class PasswordStrengthMeter extends StatelessWidget {
  final String password;

  const PasswordStrengthMeter({super.key, required this.password});

  static ({String label, Color color}) strengthMeta(int score) {
    switch (score) {
      case 1:
        return (label: 'Weak', color: AppColors.error);
      case 2:
        return (label: 'Fair', color: AppColors.brandWholesale);
      case 3:
        return (label: 'Good', color: AppColors.brandSecondary);
      case 4:
        return (label: 'Strong', color: AppColors.brandRetail);
      default:
        return (label: 'Min 8 chars', color: AppColors.textSubtle);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    final score = InputValidators.passwordStrengthScore(password);
    final meta = strengthMeta(score);

    return Padding(
      padding: const EdgeInsets.only(top: 7),
      child: Row(
        children: List.generate(4, (idx) {
          final filled = score >= idx + 1;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 4,
              margin: EdgeInsets.only(right: idx < 3 ? 5 : 0),
              decoration: BoxDecoration(
                color: filled ? meta.color : Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          );
        }),
      ),
    );
  }
}
