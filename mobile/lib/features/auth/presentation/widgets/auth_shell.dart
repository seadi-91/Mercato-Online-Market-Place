import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shared mobile Auth Shell replicating the website's `(auth)/layout.tsx`
/// ambient glow, subtle dot matrix, MercatoX brand bar, and glass card container
/// with the top gradient highlight and Sign In / Create Account mode switcher.
class AuthShell extends StatelessWidget {
  final bool isLoginActive;
  final VoidCallback onSwitchToLogin;
  final VoidCallback onSwitchToRegister;
  final Color topAccentColor;
  final Widget child;

  const AuthShell({
    super.key,
    required this.isLoginActive,
    required this.onSwitchToLogin,
    required this.onSwitchToRegister,
    this.topAccentColor = AppColors.brandPrimaryLight,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          // Top Ambient Glow (from-indigo-500/12 via-cyan-500/8 to-transparent)
          Positioned(
            top: -90,
            left: -40,
            right: -40,
            height: 360,
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.35),
                    radius: 0.9,
                    colors: [
                      AppColors.brandPrimaryLight.withValues(alpha: 0.22),
                      AppColors.brandSecondary.withValues(alpha: 0.10),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Subtle Dot Grid Pattern (opacity 0.035)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _DotGridPainter()),
            ),
          ),

          // Scrollable Auth Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Top Brand Logo Header (from CustomerHeader brand mark)
                      _BrandHeaderBar(),
                      const SizedBox(height: 18),

                      // Main Glassmorphic Auth Card
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.authCardBg.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.borderDefault),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1E1B4B).withValues(alpha: 0.45),
                              blurRadius: 32,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 2px Top Gradient Highlight Bar
                            Container(
                              height: 2,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    topAccentColor.withValues(alpha: 0.85),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Mode Switcher Tabs (Sign In | Create account)
                                  _ModeSwitcherTabs(
                                    isLoginActive: isLoginActive,
                                    onSelectLogin: onSwitchToLogin,
                                    onSelectRegister: onSwitchToRegister,
                                  ),
                                  const SizedBox(height: 20),

                                  // Screen Body
                                  child,
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandHeaderBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: AppColors.brandLogoGradient,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderDefault),
            boxShadow: [
              BoxShadow(
                color: AppColors.brandPrimaryLight.withValues(alpha: 0.30),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            'M',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(width: 11),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MercatoX',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'ETHIOPIAN DIGITAL COMMERCE',
              style: AppTextStyles.badgeText.copyWith(
                color: AppColors.brandSecondaryLight,
                fontSize: 9,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ModeSwitcherTabs extends StatelessWidget {
  final bool isLoginActive;
  final VoidCallback onSelectLogin;
  final VoidCallback onSelectRegister;

  const _ModeSwitcherTabs({
    required this.isLoginActive,
    required this.onSelectLogin,
    required this.onSelectRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.glassLight,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabPill(
              label: 'Sign In',
              isActive: isLoginActive,
              onTap: onSelectLogin,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _TabPill(
              label: 'Create account',
              isActive: !isLoginActive,
              onTap: onSelectRegister,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.brandPrimary.withValues(alpha: 0.30)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: isActive
                ? AppColors.brandPrimaryLight.withValues(alpha: 0.45)
                : Colors.transparent,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..style = PaintingStyle.fill;

    const spacing = 24.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
