import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import 'customer_demo_catalog.dart';

/// Slide-in Sidebar Drawer opened from the bottom 3-line hamburger Menu button,
/// housing Notifications, Orders, Favorites, Categories, 3-way Theme Switcher
/// (Dark / Light / System), Settings, Payment Methods, Delivery Hub, Virtual Card,
/// Escrow Help, Language, and About.
class CustomerSidebarDrawer extends StatelessWidget {
  final String customerEmail;
  final String selectedZone;
  final String selectedLanguage;
  final String selectedPaymentMethod;
  final ThemeMode selectedThemeMode;
  final int wishlistCount;
  final int unreadNotifications;
  final int activeOrdersCount;
  final VoidCallback onOpenOrders;
  final VoidCallback onOpenFavorites;
  final VoidCallback onOpenNotifications;
  final ValueChanged<String> onSelectCategory;
  final ValueChanged<ThemeMode> onSelectThemeMode;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenPaymentMethods;
  final VoidCallback onOpenLoyaltyCard;
  final VoidCallback onOpenZonePicker;
  final VoidCallback onOpenEscrowSupport;
  final VoidCallback onOpenLanguagePicker;
  final VoidCallback onOpenAbout;
  final VoidCallback onSignOut;

  const CustomerSidebarDrawer({
    super.key,
    required this.customerEmail,
    required this.selectedZone,
    required this.selectedLanguage,
    required this.selectedPaymentMethod,
    required this.selectedThemeMode,
    required this.wishlistCount,
    required this.unreadNotifications,
    required this.activeOrdersCount,
    required this.onOpenOrders,
    required this.onOpenFavorites,
    required this.onOpenNotifications,
    required this.onSelectCategory,
    required this.onSelectThemeMode,
    required this.onOpenSettings,
    required this.onOpenPaymentMethods,
    required this.onOpenLoyaltyCard,
    required this.onOpenZonePicker,
    required this.onOpenEscrowSupport,
    required this.onOpenLanguagePicker,
    required this.onOpenAbout,
    required this.onSignOut,
  });

  String get _displayName {
    final prefix = customerEmail.split('@').first.trim();
    if (prefix.isEmpty) return 'Customer';
    return prefix[0].toUpperCase() + prefix.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    return Drawer(
      backgroundColor: AppColors.drawerBg(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(22)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Sidebar Account Header
            Container(
              margin: const EdgeInsets.fromLTRB(14, 12, 14, 10),
              padding: const EdgeInsets.all(14),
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
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          gradient: AppColors.brandLogoGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _displayName[0],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selam, $_displayName',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.inkPrimary(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              customerEmail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.accentText(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _SidebarStatusPill(
                        icon: Icons.verified_user_outlined,
                        label: 'Escrow Active',
                        color: isDark
                            ? AppColors.brandRetailLight
                            : AppColors.brandRetailHover,
                      ),
                      _SidebarStatusPill(
                        icon: Icons.stars_rounded,
                        label: '1,250 pts',
                        color: isDark
                            ? AppColors.brandWholesaleLight
                            : AppColors.brandWholesaleHover,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Remaining List Items (Not Duplicated from Bottom Navigation Bar)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: [
                  const _SidebarSectionTitle('ACTIVITY & ALERTS'),
                  _SidebarListTile(
                    icon: Icons.notifications_none_rounded,
                    title: 'Notifications',
                    subtitle: 'Order alerts, OTP & flash deals',
                    badgeText: unreadNotifications > 0
                        ? '$unreadNotifications'
                        : null,
                    accentColor: AppColors.brandPrimaryLight,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenNotifications();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.inventory_2_outlined,
                    title: 'My Orders & Escrow OTP',
                    subtitle: 'Track packages & delivery codes',
                    badgeText: '$activeOrdersCount',
                    accentColor: AppColors.brandSecondary,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenOrders();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.favorite_border_rounded,
                    title: 'Saved Favorites',
                    subtitle: 'Products you liked',
                    badgeText: wishlistCount > 0 ? '$wishlistCount' : null,
                    badgeColor: AppColors.error,
                    accentColor: AppColors.error,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenFavorites();
                    },
                  ),

                  const SizedBox(height: 10),
                  const _SidebarSectionTitle('APPEARANCE / THEME'),
                  _ThemeModeSegmentedCard(
                    selectedMode: selectedThemeMode,
                    onSelectMode: onSelectThemeMode,
                  ),

                  const SizedBox(height: 12),
                  const _SidebarSectionTitle('CATEGORIES'),
                  ...CustomerDemoCatalog.categories
                      .where((c) => c.id != 'ALL')
                      .map(
                        (cat) => _SidebarListTile(
                          icon: cat.icon,
                          title: cat.label,
                          accentColor: cat.color,
                          compact: true,
                          onTap: () {
                            Navigator.of(context).pop();
                            onSelectCategory(cat.id);
                          },
                        ),
                      ),

                  const SizedBox(height: 10),
                  const _SidebarSectionTitle('SETTINGS & PREFERENCES'),
                  _SidebarListTile(
                    icon: Icons.settings_outlined,
                    title: 'App Settings',
                    subtitle: 'Alerts, OTP notifications & privacy',
                    accentColor: AppColors.brandSecondary,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenSettings();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Payment Methods',
                    subtitle: 'Default: $selectedPaymentMethod',
                    accentColor: AppColors.brandRetail,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenPaymentMethods();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.location_on_outlined,
                    title: 'Delivery Hub',
                    subtitle: selectedZone,
                    accentColor: AppColors.brandSecondary,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenZonePicker();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.translate_rounded,
                    title: 'Language',
                    subtitle: selectedLanguage,
                    accentColor: AppColors.brandPrimaryLight,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenLanguagePicker();
                    },
                  ),

                  const SizedBox(height: 10),
                  const _SidebarSectionTitle('SERVICES & MORE'),
                  _SidebarListTile(
                    icon: Icons.credit_card_rounded,
                    title: 'MercatoX Virtual Card',
                    subtitle: 'ETB 450 cashback available',
                    accentColor: AppColors.brandWholesale,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenLoyaltyCard();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.support_agent_rounded,
                    title: '24/7 Escrow Help & Support',
                    subtitle: 'Buyer protection & OTP guide',
                    accentColor: AppColors.brandRetail,
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenEscrowSupport();
                    },
                  ),
                  _SidebarListTile(
                    icon: Icons.info_outline_rounded,
                    title: 'About MercatoX & Terms',
                    subtitle: 'Version 1.0 • Privacy & Legal',
                    accentColor: AppColors.inkMuted(context),
                    onTap: () {
                      Navigator.of(context).pop();
                      onOpenAbout();
                    },
                  ),
                ],
              ),
            ),

            // Bottom Sign Out
            Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.adaptiveBorderSubtle(context),
                  ),
                ),
              ),
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  onSignOut();
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 42),
                  side: BorderSide(
                    color: AppColors.error.withValues(alpha: 0.45),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  foregroundColor: isDark
                      ? AppColors.errorLight
                      : AppColors.error,
                ),
                icon: const Icon(Icons.logout_rounded, size: 16),
                label: const Text(
                  'Sign Out',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeModeSegmentedCard extends StatelessWidget {
  final ThemeMode selectedMode;
  final ValueChanged<ThemeMode> onSelectMode;

  const _ThemeModeSegmentedCard({
    required this.selectedMode,
    required this.onSelectMode,
  });

  @override
  Widget build(BuildContext context) {
    const options = [
      (mode: ThemeMode.dark, label: 'Dark', icon: Icons.dark_mode_rounded),
      (mode: ThemeMode.light, label: 'Light', icon: Icons.light_mode_rounded),
      (
        mode: ThemeMode.system,
        label: 'System',
        icon: Icons.settings_brightness_rounded,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Row(
        children: List.generate(options.length, (i) {
          final opt = options[i];
          final active = opt.mode == selectedMode;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelectMode(opt.mode),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: EdgeInsets.only(right: i < options.length - 1 ? 4 : 0),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  gradient: active ? AppColors.primaryCtaGradient : null,
                  color: active ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      opt.icon,
                      size: 16,
                      color: active
                          ? Colors.white
                          : AppColors.inkMuted(context),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      opt.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                        color: active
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
    );
  }
}

class _SidebarStatusPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SidebarStatusPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.30)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11.5, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarSectionTitle extends StatelessWidget {
  final String label;

  const _SidebarSectionTitle(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6, top: 2),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: AppColors.inkSubtle(context),
        ),
      ),
    );
  }
}

class _SidebarListTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? badgeText;
  final Color? badgeColor;
  final Color accentColor;
  final bool compact;
  final VoidCallback onTap;

  const _SidebarListTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.badgeText,
    this.badgeColor,
    required this.accentColor,
    this.compact = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          dense: true,
          visualDensity: compact
              ? const VisualDensity(horizontal: 0, vertical: -3)
              : VisualDensity.compact,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11),
          ),
          onTap: onTap,
          leading: Container(
            width: compact ? 28 : 32,
            height: compact ? 28 : 32,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: compact ? 15 : 17, color: accentColor),
          ),
          title: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: AppColors.inkPrimary(context),
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.inkMuted(context),
                  ),
                )
              : null,
          trailing: badgeText != null
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: (badgeColor ?? AppColors.brandPrimary).withValues(
                      alpha: 0.18,
                    ),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    badgeText!,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: badgeColor == AppColors.error
                          ? (AppColors.isDark(context)
                                ? AppColors.errorLight
                                : AppColors.error)
                          : AppColors.accentText(context),
                    ),
                  ),
                )
              : Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: AppColors.inkSubtle(context),
                ),
        ),
      ),
    );
  }
}
