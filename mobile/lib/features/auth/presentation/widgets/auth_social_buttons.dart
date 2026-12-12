import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Social OAuth button stack matching the website Login & Register screens.
class AuthSocialButtons extends StatelessWidget {
  final VoidCallback onGoogleTap;
  final VoidCallback onGitHubTap;
  final Color googleHoverAccent;

  const AuthSocialButtons({
    super.key,
    required this.onGoogleTap,
    required this.onGitHubTap,
    this.googleHoverAccent = AppColors.brandPrimaryLight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SocialButton(
          label: 'Continue with Google account',
          leading: const SizedBox(
            width: 18,
            height: 18,
            child: CustomPaint(painter: _GoogleLogoPainter()),
          ),
          backgroundColor: AppColors.glassLight,
          borderColor: AppColors.borderDefault,
          textColor: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          onTap: onGoogleTap,
        ),
        const SizedBox(height: 10),
        _SocialButton(
          label: 'Continue with GitHub account',
          leading: const SizedBox(
            width: 18,
            height: 18,
            child: CustomPaint(painter: _GitHubLogoPainter()),
          ),
          backgroundColor: Colors.white.withValues(alpha: 0.02),
          borderColor: AppColors.borderDefault,
          textColor: AppColors.textSecondary,
          fontWeight: FontWeight.w500,
          onTap: onGitHubTap,
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Widget leading;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final FontWeight fontWeight;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.leading,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.fontWeight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11.5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              leading,
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: fontWeight,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Official 4-color Google "G" mark.
class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final stroke = size.width * 0.19;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Red top arc
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, -2.55, 1.85, false, paint);

    // Yellow left arc
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, 2.55, 1.18, false, paint);

    // Green bottom arc
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, 0.72, 1.83, false, paint);

    // Blue right arc
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, -0.08, 0.85, false, paint);

    // Blue horizontal bar
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;
    canvas.drawLine(
      Offset(center.dx, center.dy),
      Offset(size.width * 0.94, center.dy),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Clean GitHub mark silhouette.
class _GitHubLogoPainter extends CustomPainter {
  const _GitHubLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.textPrimary
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.5, h * 0.08)
      ..cubicTo(w * 0.25, h * 0.08, w * 0.08, h * 0.26, w * 0.08, h * 0.50)
      ..cubicTo(w * 0.08, h * 0.69, w * 0.20, h * 0.85, w * 0.37, h * 0.90)
      ..lineTo(w * 0.37, h * 0.79)
      ..cubicTo(w * 0.26, h * 0.81, w * 0.24, h * 0.74, w * 0.24, h * 0.74)
      ..cubicTo(w * 0.22, h * 0.69, w * 0.19, h * 0.67, w * 0.19, h * 0.67)
      ..cubicTo(w * 0.15, h * 0.65, w * 0.20, h * 0.65, w * 0.20, h * 0.65)
      ..cubicTo(w * 0.24, h * 0.65, w * 0.26, h * 0.69, w * 0.26, h * 0.69)
      ..cubicTo(w * 0.30, h * 0.76, w * 0.36, h * 0.74, w * 0.38, h * 0.73)
      ..lineTo(w * 0.38, h * 0.66)
      ..cubicTo(w * 0.29, h * 0.65, w * 0.20, h * 0.61, w * 0.20, h * 0.45)
      ..cubicTo(w * 0.20, h * 0.40, w * 0.22, h * 0.36, w * 0.25, h * 0.33)
      ..cubicTo(w * 0.24, h * 0.31, w * 0.23, h * 0.26, w * 0.25, h * 0.20)
      ..cubicTo(w * 0.25, h * 0.20, w * 0.29, h * 0.19, w * 0.38, h * 0.25)
      ..cubicTo(w * 0.45, h * 0.23, w * 0.55, h * 0.23, w * 0.62, h * 0.25)
      ..cubicTo(w * 0.71, h * 0.19, w * 0.75, h * 0.20, w * 0.75, h * 0.20)
      ..cubicTo(w * 0.77, h * 0.26, w * 0.76, h * 0.31, w * 0.75, h * 0.33)
      ..cubicTo(w * 0.78, h * 0.36, w * 0.80, h * 0.40, w * 0.80, h * 0.45)
      ..cubicTo(w * 0.80, h * 0.61, w * 0.71, h * 0.65, w * 0.62, h * 0.66)
      ..lineTo(w * 0.62, h * 0.90)
      ..cubicTo(w * 0.80, h * 0.85, w * 0.92, h * 0.69, w * 0.92, h * 0.50)
      ..cubicTo(w * 0.92, h * 0.26, w * 0.75, h * 0.08, w * 0.5, h * 0.08)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
