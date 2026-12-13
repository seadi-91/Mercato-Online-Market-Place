import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Clean mobile top app bar for Customers with MercatoX emblem,
/// greeting, tappable Addis Ababa delivery zone, and Wishlist shortcut.
class CustomerHomeAppBar extends StatelessWidget {
  final String customerEmail;
  final String selectedZone;
  final int wishlistCount;
  final VoidCallback onZoneTap;
  final VoidCallback onWishlistTap;

  const CustomerHomeAppBar({
    super.key,
    required this.customerEmail,
    required this.selectedZone,
    required this.wishlistCount,
    required this.onZoneTap,
    required this.onWishlistTap,
  });

  String get _friendlyName {
    final prefix = customerEmail.split('@').first.trim();
    if (prefix.isEmpty) return 'Customer';
    return prefix[0].toUpperCase() + prefix.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accentText(context);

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
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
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
          const SizedBox(width: 11),

          // Greeting + Tappable Delivery Zone Selector
          Expanded(
            child: GestureDetector(
              onTap: onZoneTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          'Selam, $_friendlyName',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(context),
                            letterSpacing: -0.3,
                          ),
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
                              alpha: 0.30,
                            ),
                          ),
                        ),
                        child: Text(
                          'CUSTOMER',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                            color: accent,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2.5),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 12,
                        color: accent,
                      ),
                      const SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          selectedZone,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.inkMuted(context),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 14,
                        color: AppColors.inkMuted(context),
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
            badgeColor: AppColors.error,
            onTap: onWishlistTap,
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final int badgeCount;
  final Color badgeColor;
  final VoidCallback onTap;

  const _HeaderIconButton({
    required this.icon,
    this.badgeCount = 0,
    this.badgeColor = AppColors.brandPrimary,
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
              color: AppColors.surfaceBg(context),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
            ),
            child: Icon(
              icon,
              size: 19,
              color: AppColors.inkSecondary(context),
            ),
          ),
          if (badgeCount > 0)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: AppColors.scaffoldBg(context),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
