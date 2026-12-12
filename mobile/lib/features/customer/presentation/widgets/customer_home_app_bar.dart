import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Modern mobile top app bar for logged-in Customers with MercatoX badge,
/// tappable delivery location selector, and notification / wishlist shortcuts.
class CustomerHomeAppBar extends StatelessWidget {
  final String customerEmail;
  final String selectedZone;
  final int wishlistCount;
  final VoidCallback onZoneTap;
  final VoidCallback onWishlistTap;
  final VoidCallback onNotificationTap;

  const CustomerHomeAppBar({
    super.key,
    required this.customerEmail,
    required this.selectedZone,
    required this.wishlistCount,
    required this.onZoneTap,
    required this.onWishlistTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Row(
        children: [
          // Brand Logo Badge
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: AppColors.brandLogoGradient,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.borderDefault),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brandPrimaryLight.withValues(alpha: 0.28),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Text(
              'M',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Deliver To / Customer Greeting
          Expanded(
            child: GestureDetector(
              onTap: onZoneTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'MercatoX',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.brandSecondary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.brandSecondary.withValues(
                              alpha: 0.35,
                            ),
                          ),
                        ),
                        child: const Text(
                          'CUSTOMER',
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brandSecondaryLight,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 12,
                        color: AppColors.brandSecondaryLight,
                      ),
                      const SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          'Deliver to $selectedZone',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 14,
                        color: AppColors.textMuted,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Wishlist Button
          _HeaderIconButton(
            icon: Icons.favorite_border_rounded,
            badgeCount: wishlistCount,
            onTap: onWishlistTap,
          ),
          const SizedBox(width: 8),

          // Notifications Bell
          _HeaderIconButton(
            icon: Icons.notifications_none_rounded,
            showDot: true,
            onTap: onNotificationTap,
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final int badgeCount;
  final bool showDot;
  final VoidCallback onTap;

  const _HeaderIconButton({
    required this.icon,
    this.badgeCount = 0,
    this.showDot = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.authCardBg,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.borderDefault),
            ),
            child: Icon(icon, size: 19, color: AppColors.textSecondary),
          ),
          if (badgeCount > 0)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                decoration: BoxDecoration(
                  color: AppColors.brandPrimary,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: AppColors.backgroundDark, width: 1.5),
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            )
          else if (showDot)
            Positioned(
              top: 7,
              right: 8,
              child: Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.brandSecondaryLight,
                  border: Border.all(color: AppColors.authCardBg, width: 1),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
