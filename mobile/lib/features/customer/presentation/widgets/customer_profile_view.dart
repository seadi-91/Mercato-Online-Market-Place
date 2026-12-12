import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Polished, hard-coded Customer Profile UI displaying identity, KYC verification,
/// loyalty cashback wallet, account metadata, delivery/payment summary, and
/// direct navigation to the dedicated Settings page.
class CustomerProfileView extends StatelessWidget {
  final String customerEmail;
  final String selectedZone;
  final String selectedLanguage;
  final String selectedPaymentMethod;
  final int ordersCount;
  final int favoritesCount;
  final VoidCallback onOpenOrders;
  final VoidCallback onOpenFavorites;
  final VoidCallback onOpenZonePicker;
  final VoidCallback onOpenPaymentMethods;
  final VoidCallback onOpenLoyaltyCard;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenEscrowHelp;
  final VoidCallback onSignOut;

  const CustomerProfileView({
    super.key,
    required this.customerEmail,
    required this.selectedZone,
    required this.selectedLanguage,
    required this.selectedPaymentMethod,
    required this.ordersCount,
    required this.favoritesCount,
    required this.onOpenOrders,
    required this.onOpenFavorites,
    required this.onOpenZonePicker,
    required this.onOpenPaymentMethods,
    required this.onOpenLoyaltyCard,
    required this.onOpenSettings,
    required this.onOpenEscrowHelp,
    required this.onSignOut,
  });

  String get _paymentLabel => switch (selectedPaymentMethod) {
    'TELEBIRR' => 'Telebirr SuperApp',
    'CHAPA' => 'Chapa (Cards / Awash)',
    'CBE' => 'CBE Birr Transfer',
    _ => selectedPaymentMethod,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final emerald = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;
    final amber = isDark
        ? AppColors.brandWholesaleLight
        : AppColors.brandWholesaleHover;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: AppColors.inkPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Customer identity, escrow & account hub',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.inkMuted(context),
                      ),
                    ),
                  ],
                ),
              ),
              Material(
                color: AppColors.surfaceBg(context),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: AppColors.adaptiveBorderSubtle(context),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onOpenSettings,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          size: 16,
                          color: accent,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // 1. Identity Hero Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceBg(context),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.brandPrimaryLight.withValues(alpha: 0.30),
              ),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            gradient: AppColors.brandLogoGradient,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'DK',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Positioned(
                          right: -3,
                          bottom: -3,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: AppColors.brandRetail,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.surfaceBg(context),
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              size: 12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Dawit Kebede',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.inkPrimary(context),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: amber.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: Text(
                                  'GOLD',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: amber,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            customerEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: accent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'ID: MX-CUS-2048 • $selectedZone',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    _StatusPill(
                      icon: Icons.verified_rounded,
                      label: 'KYC Verified',
                      color: emerald,
                    ),
                    _StatusPill(
                      icon: Icons.shield_outlined,
                      label: 'Escrow Active',
                      color: accent,
                    ),
                    _StatusPill(
                      icon: Icons.workspace_premium_outlined,
                      label: 'Gold Member',
                      color: amber,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Activity Metrics Row
          Row(
            children: [
              Expanded(
                child: _ProfileStatTile(
                  value: '$ordersCount',
                  label: 'Orders',
                  icon: Icons.inventory_2_outlined,
                  color: accent,
                  onTap: onOpenOrders,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatTile(
                  value: '$favoritesCount',
                  label: 'Favorites',
                  icon: Icons.favorite_border_rounded,
                  color: AppColors.error,
                  onTap: onOpenFavorites,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatTile(
                  value: '1,250',
                  label: 'Points',
                  icon: Icons.stars_rounded,
                  color: amber,
                  onTap: onOpenLoyaltyCard,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // 3. Hard-Coded Gold Cashback Wallet Banner
          GestureDetector(
            onTap: onOpenLoyaltyCard,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF312E81),
                    Color(0xFF1E1B4B),
                    Color(0xFF0E7490),
                  ],
                ),
                border: Border.all(
                  color: AppColors.brandSecondaryLight.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MERCATOX GOLD WALLET',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: AppColors.brandSecondarySoft,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'ETB 450.00 Cashback Ready',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '3% instant rewards on Telebirr & Chapa orders',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white70,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // 4. Hard-Coded Account Details Card
          const _ProfileSectionLabel('Account Details'),
          const SizedBox(height: 8),
          _InfoGroupCard(
            rows: [
              const _DetailRowData(
                icon: Icons.person_outline_rounded,
                label: 'Full Name',
                value: 'Dawit Kebede',
              ),
              const _DetailRowData(
                icon: Icons.phone_outlined,
                label: 'Phone Number',
                value: '+251 911 234 567',
              ),
              const _DetailRowData(
                icon: Icons.badge_outlined,
                label: 'Account Role',
                value: 'Verified Customer',
              ),
              const _DetailRowData(
                icon: Icons.verified_user_outlined,
                label: 'Verification',
                value: 'National ID • KYC Verified',
              ),
              const _DetailRowData(
                icon: Icons.calendar_today_outlined,
                label: 'Member Since',
                value: 'January 2025',
              ),
              _DetailRowData(
                icon: Icons.translate_rounded,
                label: 'Language',
                value: selectedLanguage,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 5. Hard-Coded Delivery & Payment Card
          const _ProfileSectionLabel('Delivery & Payment Preferences'),
          const SizedBox(height: 8),
          _InfoGroupCard(
            rows: [
              _DetailRowData(
                icon: Icons.location_on_outlined,
                label: 'Delivery Hub',
                value: selectedZone,
              ),
              const _DetailRowData(
                icon: Icons.home_work_outlined,
                label: 'Saved Street',
                value: 'Bole Medhanialem, Woreda 03, House #204',
              ),
              _DetailRowData(
                icon: Icons.payment_rounded,
                label: 'Default Payment',
                value: _paymentLabel,
              ),
              const _DetailRowData(
                icon: Icons.security_rounded,
                label: 'Escrow Protection',
                value: '100% Buyer Shield Active',
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 6. Quick Actions & Settings Link
          const _ProfileSectionLabel('Quick Actions & Settings'),
          const SizedBox(height: 8),
          _ProfileActionTile(
            icon: Icons.settings_outlined,
            title: 'App Settings & Privacy',
            subtitle: 'Theme, alerts, security lock & account preferences',
            accentColor: accent,
            onTap: onOpenSettings,
          ),
          _ProfileActionTile(
            icon: Icons.inventory_2_outlined,
            title: 'My Orders & Escrow OTP',
            subtitle: '$ordersCount active or past order(s)',
            accentColor: AppColors.brandSecondary,
            onTap: onOpenOrders,
          ),
          _ProfileActionTile(
            icon: Icons.location_on_outlined,
            title: 'Change Delivery Hub',
            subtitle: selectedZone,
            accentColor: AppColors.brandPrimaryLight,
            onTap: onOpenZonePicker,
          ),
          _ProfileActionTile(
            icon: Icons.credit_card_outlined,
            title: 'Payment Methods',
            subtitle: _paymentLabel,
            accentColor: emerald,
            onTap: onOpenPaymentMethods,
          ),
          _ProfileActionTile(
            icon: Icons.favorite_border_rounded,
            title: 'Saved Favorites',
            subtitle: '$favoritesCount saved product(s)',
            accentColor: AppColors.error,
            onTap: onOpenFavorites,
          ),
          _ProfileActionTile(
            icon: Icons.support_agent_rounded,
            title: '24/7 Escrow Help & Support',
            subtitle: 'Buyer protection & SMS OTP assistance',
            accentColor: emerald,
            onTap: onOpenEscrowHelp,
          ),
          const SizedBox(height: 10),

          // 7. Sign Out Button
          OutlinedButton.icon(
            onPressed: onSignOut,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              side: BorderSide(color: AppColors.error.withValues(alpha: 0.45)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              foregroundColor: isDark ? AppColors.errorLight : AppColors.error,
            ),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text(
              'Sign Out',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSectionLabel extends StatelessWidget {
  final String text;

  const _ProfileSectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w800,
        color: AppColors.inkPrimary(context),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatusPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.5, color: color),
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

class _ProfileStatTile extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ProfileStatTile({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(height: 5),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.inkPrimary(context),
                ),
              ),
              const SizedBox(height: 1),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkMuted(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRowData {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRowData({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class _InfoGroupCard extends StatelessWidget {
  final List<_DetailRowData> rows;

  const _InfoGroupCard({required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Column(
        children: List.generate(rows.length, (i) {
          final row = rows[i];
          final isLast = i == rows.length - 1;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : Border(
                      bottom: BorderSide(
                        color: AppColors.adaptiveBorderSubtle(context),
                      ),
                    ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.adaptiveGlass(context),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(
                    row.icon,
                    size: 16,
                    color: AppColors.accentText(context),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  flex: 4,
                  child: Text(
                    row.label,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.inkMuted(context),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 6,
                  child: Text(
                    row.value,
                    textAlign: TextAlign.end,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkPrimary(context),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _ProfileActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _ProfileActionTile({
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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: accentColor),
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

