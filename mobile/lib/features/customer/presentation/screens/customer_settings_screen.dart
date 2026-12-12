import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Dedicated Customer Settings Page UI with appearance mode switcher,
/// language & currency settings, notification/OTP toggles, security controls,
/// delivery/payment shortcuts, and app info.
class CustomerSettingsScreen extends StatefulWidget {
  final String customerEmail;
  final String selectedZone;
  final String selectedLanguage;
  final String selectedPaymentMethod;
  final bool pushNotificationsEnabled;
  final bool smsOtpAlertsEnabled;
  final ValueChanged<bool> onPushNotificationsChanged;
  final ValueChanged<bool> onSmsOtpAlertsChanged;
  final VoidCallback onOpenZonePicker;
  final VoidCallback onOpenPaymentMethods;
  final VoidCallback onOpenLanguagePicker;
  final VoidCallback onSignOut;

  const CustomerSettingsScreen({
    super.key,
    required this.customerEmail,
    required this.selectedZone,
    required this.selectedLanguage,
    required this.selectedPaymentMethod,
    required this.pushNotificationsEnabled,
    required this.smsOtpAlertsEnabled,
    required this.onPushNotificationsChanged,
    required this.onSmsOtpAlertsChanged,
    required this.onOpenZonePicker,
    required this.onOpenPaymentMethods,
    required this.onOpenLanguagePicker,
    required this.onSignOut,
  });

  @override
  State<CustomerSettingsScreen> createState() => _CustomerSettingsScreenState();
}

class _CustomerSettingsScreenState extends State<CustomerSettingsScreen> {
  late bool _pushEnabled;
  late bool _smsOtpEnabled;
  bool _priceDropAlerts = true;
  bool _emailReceipts = true;
  bool _biometricLock = false;
  bool _twoFactorAuth = true;
  bool _courierLocationShare = true;
  String _cacheLabel = '14.2 MB cached';

  @override
  void initState() {
    super.initState();
    _pushEnabled = widget.pushNotificationsEnabled;
    _smsOtpEnabled = widget.smsOtpAlertsEnabled;
  }

  String get _paymentDisplay => switch (widget.selectedPaymentMethod) {
    'TELEBIRR' => 'Telebirr SuperApp',
    'CHAPA' => 'Chapa (Cards / Awash)',
    'CBE' => 'CBE Birr Transfer',
    _ => widget.selectedPaymentMethod,
  };

  void _showSnack(String message, {Color iconColor = AppColors.brandRetail}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded, size: 17, color: iconColor),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final emerald = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg(context),
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppColors.inkPrimary(context),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Settings & Preferences',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: AppColors.inkPrimary(context),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.brandPrimary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(
                color: AppColors.brandPrimaryLight.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              'v1.0.0',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Account Header Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceBg(context),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.adaptiveBorderSubtle(context),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: AppColors.brandLogoGradient,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'DK',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dawit Kebede • Gold Tier',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.customerEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: emerald.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        'KYC OK',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: emerald,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // 1. Appearance & Display
              const _SettingsSectionTitle('APPEARANCE & DISPLAY'),
              const SizedBox(height: 8),
              ValueListenableBuilder<ThemeMode>(
                valueListenable: appThemeModeNotifier,
                builder: (context, activeMode, _) {
                  const modes = [
                    (
                      mode: ThemeMode.dark,
                      label: 'Dark',
                      icon: Icons.dark_mode_rounded,
                    ),
                    (
                      mode: ThemeMode.light,
                      label: 'Light',
                      icon: Icons.light_mode_rounded,
                    ),
                    (
                      mode: ThemeMode.system,
                      label: 'System',
                      icon: Icons.settings_brightness_rounded,
                    ),
                  ];

                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceBg(context),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.adaptiveBorderSubtle(context),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.palette_outlined,
                              size: 16,
                              color: accent,
                            ),
                            const SizedBox(width: 7),
                            Text(
                              'Theme Mode',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.inkPrimary(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: List.generate(modes.length, (i) {
                            final opt = modes[i];
                            final selected = opt.mode == activeMode;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  appThemeModeNotifier.value = opt.mode;
                                  _showSnack(
                                    'Theme switched to ${opt.label} mode',
                                  );
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  margin: EdgeInsets.only(
                                    right: i < modes.length - 1 ? 6 : 0,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: selected
                                        ? AppColors.primaryCtaGradient
                                        : null,
                                    color: selected
                                        ? null
                                        : AppColors.adaptiveGlass(context),
                                    borderRadius: BorderRadius.circular(11),
                                    border: Border.all(
                                      color: selected
                                          ? Colors.transparent
                                          : AppColors.adaptiveBorderSubtle(
                                              context,
                                            ),
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        opt.icon,
                                        size: 17,
                                        color: selected
                                            ? Colors.white
                                            : AppColors.inkMuted(context),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        opt.label,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: selected
                                              ? Colors.white
                                              : AppColors.inkSecondary(context),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              _SettingsNavTile(
                icon: Icons.translate_rounded,
                title: 'App Language',
                subtitle: widget.selectedLanguage,
                accentColor: AppColors.brandPrimaryLight,
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onOpenLanguagePicker();
                },
              ),
              _SettingsNavTile(
                icon: Icons.currency_exchange_rounded,
                title: 'Storefront Currency',
                subtitle: 'ETB • Ethiopian Birr (Default)',
                accentColor: AppColors.brandSecondary,
                onTap: () => _showSnack('Currency fixed to Ethiopian Birr (ETB)'),
              ),
              const SizedBox(height: 16),

              // 2. Notifications & Alerts
              const _SettingsSectionTitle('NOTIFICATIONS & ALERTS'),
              const SizedBox(height: 8),
              _SettingsGroupBox(
                children: [
                  _SettingsSwitchRow(
                    icon: Icons.notifications_active_outlined,
                    iconColor: AppColors.brandPrimaryLight,
                    title: 'Push Notifications',
                    subtitle: 'Order tracking, flash deals & restocks',
                    value: _pushEnabled,
                    onChanged: (val) {
                      setState(() => _pushEnabled = val);
                      widget.onPushNotificationsChanged(val);
                    },
                  ),
                  _SettingsSwitchRow(
                    icon: Icons.sms_outlined,
                    iconColor: emerald,
                    title: 'SMS Escrow OTP Alerts',
                    subtitle: 'Send 4-digit courier release code via SMS',
                    value: _smsOtpEnabled,
                    onChanged: (val) {
                      setState(() => _smsOtpEnabled = val);
                      widget.onSmsOtpAlertsChanged(val);
                    },
                  ),
                  _SettingsSwitchRow(
                    icon: Icons.local_offer_outlined,
                    iconColor: AppColors.brandWholesale,
                    title: 'Flash Deals & Price Drops',
                    subtitle: 'Alerts on saved favorite items',
                    value: _priceDropAlerts,
                    onChanged: (val) => setState(() => _priceDropAlerts = val),
                  ),
                  _SettingsSwitchRow(
                    icon: Icons.receipt_long_outlined,
                    iconColor: accent,
                    title: 'Email Invoices & Receipts',
                    subtitle: 'Deliver VAT & escrow summaries to email',
                    value: _emailReceipts,
                    isLast: true,
                    onChanged: (val) => setState(() => _emailReceipts = val),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 3. Security & Escrow Privacy
              const _SettingsSectionTitle('SECURITY & ESCROW PRIVACY'),
              const SizedBox(height: 8),
              _SettingsGroupBox(
                children: [
                  _SettingsSwitchRow(
                    icon: Icons.fingerprint_rounded,
                    iconColor: accent,
                    title: 'Biometric / Face Unlock',
                    subtitle: 'Verify identity before Telebirr checkout',
                    value: _biometricLock,
                    onChanged: (val) => setState(() => _biometricLock = val),
                  ),
                  _SettingsSwitchRow(
                    icon: Icons.phonelink_lock_rounded,
                    iconColor: emerald,
                    title: 'Two-Factor Verification (2FA)',
                    subtitle: 'Protect sign-in with +251 911 ••• 567',
                    value: _twoFactorAuth,
                    onChanged: (val) => setState(() => _twoFactorAuth = val),
                  ),
                  _SettingsSwitchRow(
                    icon: Icons.my_location_rounded,
                    iconColor: AppColors.brandPrimaryLight,
                    title: 'Live Courier Pin Sharing',
                    subtitle: 'Share Addis Ababa drop-off pin with driver',
                    value: _courierLocationShare,
                    isLast: true,
                    onChanged: (val) =>
                        setState(() => _courierLocationShare = val),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _SettingsNavTile(
                icon: Icons.lock_reset_rounded,
                title: 'Change Account Password',
                subtitle: 'Last updated 30 days ago',
                accentColor: AppColors.brandWholesale,
                onTap: () => _showSnack(
                  'Password reset link sent to ${widget.customerEmail}',
                ),
              ),
              const SizedBox(height: 16),

              // 4. Shopping & Delivery Preferences
              const _SettingsSectionTitle('SHOPPING & DELIVERY'),
              const SizedBox(height: 8),
              _SettingsNavTile(
                icon: Icons.location_on_outlined,
                title: 'Default Delivery Hub',
                subtitle: widget.selectedZone,
                accentColor: AppColors.brandSecondary,
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onOpenZonePicker();
                },
              ),
              _SettingsNavTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Default Payment Gateway',
                subtitle: _paymentDisplay,
                accentColor: emerald,
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onOpenPaymentMethods();
                },
              ),
              const SizedBox(height: 16),

              // 5. Storage & Legal
              const _SettingsSectionTitle('STORAGE & LEGAL'),
              const SizedBox(height: 8),
              _SettingsNavTile(
                icon: Icons.cleaning_services_outlined,
                title: 'Clear Cached Images',
                subtitle: _cacheLabel,
                accentColor: accent,
                onTap: () {
                  setState(() => _cacheLabel = '0.0 MB cached (Clean)');
                  _showSnack('Cleared 14.2 MB of temporary product cache');
                },
              ),
              _SettingsNavTile(
                icon: Icons.gavel_outlined,
                title: 'Terms, Privacy & Escrow Policy',
                subtitle: 'MercatoX Ethiopia Buyer Protection Terms',
                accentColor: AppColors.inkMuted(context),
                onTap: () => _showSnack(
                  'MercatoX Escrow protects 100% of verified orders',
                ),
              ),
              const SizedBox(height: 12),

              // Sign Out
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onSignOut();
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  side: BorderSide(
                    color: AppColors.error.withValues(alpha: 0.45),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  foregroundColor: isDark
                      ? AppColors.errorLight
                      : AppColors.error,
                ),
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text(
                  'Sign Out of Account',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String text;

  const _SettingsSectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.9,
        color: AppColors.inkSubtle(context),
      ),
    );
  }
}

class _SettingsGroupBox extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroupBox({required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingsSwitchRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isLast;

  const _SettingsSwitchRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.adaptiveBorderSubtle(context),
                ),
              ),
      ),
      child: SwitchListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
        secondary: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 17, color: iconColor),
        ),
        value: value,
        activeThumbColor: AppColors.accentText(context),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.inkPrimary(context),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 11, color: AppColors.inkMuted(context)),
        ),
        onChanged: onChanged,
      ),
    );
  }
}

class _SettingsNavTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _SettingsNavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Material(
        color: AppColors.surfaceBg(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          dense: true,
          onTap: onTap,
          leading: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 17, color: accentColor),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.inkPrimary(context),
            ),
          ),
          subtitle: Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, color: AppColors.inkMuted(context)),
          ),
          trailing: Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.inkMuted(context),
          ),
        ),
      ),
    );
  }
}
