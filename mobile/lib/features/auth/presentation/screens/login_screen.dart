import 'package:material_ui/material_ui.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/inputs/custom_text_field.dart';
import '../widgets/auth_shell.dart';
import '../widgets/auth_social_buttons.dart';

/// MercatoX Mobile Login Screen (UI Only) matching the website's
/// `app/(auth)/login/page.tsx` layout, colors, and interactive states.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = true;
  String? _identifierError;
  String? _passwordError;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _navigateToRegister() {
    Navigator.of(context).pushReplacementNamed(RouteNames.register);
  }

  void _showUiNotice(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.check_circle_outline,
              size: 18,
              color: isError ? AppColors.errorLight : AppColors.brandRetailLight,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }

  void _handleSignInPreview() {
    final identifier = _identifierController.text.trim();
    final password = _passwordController.text;

    String? idErr;
    String? pwErr;

    if (identifier.isEmpty) {
      idErr = 'Please enter your phone number or email';
    }
    if (password.isEmpty) {
      pwErr = 'Password is required';
    } else if (password.length < 6) {
      pwErr = 'Password must be at least 6 characters';
    }

    setState(() {
      _identifierError = idErr;
      _passwordError = pwErr;
    });

    if (idErr == null && pwErr == null) {
      if (identifier.toLowerCase() == 'customer@gmail.com' &&
          password == 'cust123') {
        Navigator.of(context).pushReplacementNamed(
          RouteNames.customerHome,
          arguments: identifier.toLowerCase(),
        );
      } else {
        setState(() {
          _passwordError =
              'Invalid credentials. Use customer@gmail.com / cust123 for Customer access.';
        });
        _showUiNotice(
          'Invalid email or password. Try customer@gmail.com / cust123',
          isError: true,
        );
      }
    }
  }

  void _showForgotPasswordModal() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.authCardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.borderDefault),
        ),
        title: const Text(
          'Reset Password',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your registered Ethiopian phone number or email to receive a password recovery code.',
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 12),
            const CustomTextField(
              label: 'Phone or Email',
              hintText: '+251 911 22 33 44 or name@domain.com',
              prefixIcon: Icons.mail_outline_rounded,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.brandPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              _showUiNotice('Recovery link preview triggered.');
            },
            child: const Text('Send Code'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      isLoginActive: true,
      topAccentColor: AppColors.brandPrimaryLight,
      onSwitchToLogin: () {},
      onSwitchToRegister: _navigateToRegister,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title & Subtitle
          const Text(
            'Sign in to your account',
            textAlign: TextAlign.center,
            style: AppTextStyles.headingLarge,
          ),
          const SizedBox(height: 4),
          const Text(
            'Access your orders, wishlist & Ethiopian marketplace',
            textAlign: TextAlign.center,
            style: AppTextStyles.subtitle,
          ),
          const SizedBox(height: 22),

          // Phone Number or Email Field
          CustomTextField(
            controller: _identifierController,
            label: 'Phone Number or Email',
            hintText: '+251 9... or name@domain.com',
            prefixIcon: Icons.person_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            errorText: _identifierError,
            onChanged: (_) {
              if (_identifierError != null) {
                setState(() => _identifierError = null);
              } else {
                setState(() {});
              }
            },
            suffixIcon: _identifierController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: AppColors.textSubtle,
                    ),
                    onPressed: () {
                      _identifierController.clear();
                      setState(() {});
                    },
                  )
                : null,
          ),
          const SizedBox(height: 16),

          // Password Field + Forgot Password link
          CustomTextField(
            controller: _passwordController,
            label: 'Password',
            hintText: '••••••••••••',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            errorText: _passwordError,
            trailingLabelWidget: GestureDetector(
              onTap: _showForgotPasswordModal,
              child: const Text(
                'Forgot password?',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.brandPrimarySoft,
                ),
              ),
            ),
            onChanged: (_) {
              if (_passwordError != null) {
                setState(() => _passwordError = null);
              }
            },
            onEditingComplete: _handleSignInPreview,
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 17,
                color: AppColors.textMuted,
              ),
              onPressed: () {
                setState(() => _obscurePassword = !_obscurePassword);
              },
            ),
          ),
          const SizedBox(height: 10),

          // Remember this device checkbox
          InkWell(
            onTap: () => setState(() => _rememberMe = !_rememberMe),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged: (v) => setState(() => _rememberMe = v ?? true),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Remember this device for 30 days',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Submit CTA Button
          PrimaryButton(
            label: 'Sign In to Account',
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: _handleSignInPreview,
          ),
          const SizedBox(height: 20),

          // Divider: OR CONTINUE WITH
          Row(
            children: [
              const Expanded(
                child: Divider(color: AppColors.borderDefault, thickness: 1),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'OR CONTINUE WITH',
                  style: AppTextStyles.badgeText.copyWith(
                    color: AppColors.textSubtle,
                    fontSize: 10,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              const Expanded(
                child: Divider(color: AppColors.borderDefault, thickness: 1),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Social OAuth Buttons
          AuthSocialButtons(
            onGoogleTap: () => _showUiNotice('Google Sign-In UI tapped'),
            onGitHubTap: () => _showUiNotice('GitHub Sign-In UI tapped'),
          ),
          const SizedBox(height: 20),

          // Bottom Switch Link
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                "Don't have an account yet? ",
                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
              GestureDetector(
                onTap: _navigateToRegister,
                child: const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandPrimarySoft,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
