import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// 4-Step progress indicator for the B2B Supplier registration flow.
class SupplierStepperHeader extends StatelessWidget {
  final int currentStep; // 1..4
  final ValueChanged<int> onStepSelected;

  const SupplierStepperHeader({
    super.key,
    required this.currentStep,
    required this.onStepSelected,
  });

  static const List<({int step, String title, IconData icon})> _steps = [
    (step: 1, title: 'Rep', icon: Icons.person_outline_rounded),
    (step: 2, title: 'Enterprise', icon: Icons.business_outlined),
    (step: 3, title: 'Docs', icon: Icons.fact_check_outlined),
    (step: 4, title: 'Security', icon: Icons.lock_outline_rounded),
  ];

  String get _progressLabel {
    switch (currentStep) {
      case 1:
        return '25% Completed';
      case 2:
        return '50% Completed';
      case 3:
        return '75% Completed';
      default:
        return 'Final Step — 100%';
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentTitle =
        _steps.firstWhere((s) => s.step == currentStep).title;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF022C22).withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.brandRetail.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.brandRetail.withValues(alpha: 0.20),
                        border: Border.all(
                          color: AppColors.brandRetail.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        '$currentStep',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brandRetailLight,
                        ),
                      ),
                    ),
                    const SizedBox(width: 7),
                    Flexible(
                      child: Text(
                        'Step $currentStep of 4: $currentTitle',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.brandRetail.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: AppColors.brandRetail.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  _progressLabel,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandRetailLight,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Progress Track
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: currentStep / 4.0,
              minHeight: 5,
              backgroundColor: Colors.white.withValues(alpha: 0.10),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.brandRetailLight,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 4 Stepper Pills
          Row(
            children: _steps.map((s) {
              final isCompleted = s.step < currentStep;
              final isCurrent = s.step == currentStep;

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: s.step < 4 ? 6 : 0),
                  child: GestureDetector(
                    onTap: () => onStepSelected(s.step),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: isCurrent
                            ? AppColors.brandRetail.withValues(alpha: 0.18)
                            : isCompleted
                                ? AppColors.brandRetail.withValues(alpha: 0.06)
                                : Colors.white.withValues(alpha: 0.02),
                        border: Border.all(
                          color: isCurrent
                              ? AppColors.brandRetail
                              : isCompleted
                                  ? AppColors.brandRetail.withValues(alpha: 0.35)
                                  : Colors.white.withValues(alpha: 0.06),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted
                                  ? AppColors.brandRetailLight
                                  : isCurrent
                                      ? AppColors.brandRetail
                                      : Colors.white.withValues(alpha: 0.10),
                            ),
                            alignment: Alignment.center,
                            child: isCompleted
                                ? const Icon(
                                    Icons.check_rounded,
                                    size: 11,
                                    color: Colors.black,
                                  )
                                : Text(
                                    '${s.step}',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: isCurrent
                                          ? Colors.black
                                          : AppColors.textMuted,
                                    ),
                                  ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            s.title,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: isCurrent
                                  ? AppColors.brandRetailLight
                                  : isCompleted
                                      ? AppColors.textSecondary
                                      : AppColors.textSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
