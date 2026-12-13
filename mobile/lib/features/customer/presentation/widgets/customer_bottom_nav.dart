import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Clean adaptive mobile bottom navigation bar with Home, Explore, Cart, Profile,
/// and a bottom-pinned 3-line hamburger Menu button (`onMenuTap`).
class CustomerBottomNav extends StatelessWidget {
  final int currentIndex;
  final int cartCount;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onMenuTap;

  const CustomerBottomNav({
    super.key,
    required this.currentIndex,
    required this.cartCount,
    required this.onTabSelected,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    const navTabs = [
      (
        tabIndex: 0,
        label: 'Home',
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
      ),
      (
        tabIndex: 1,
        label: 'Explore',
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view_rounded,
      ),
      (
        tabIndex: 2,
        label: 'Cart',
        icon: Icons.shopping_cart_outlined,
        activeIcon: Icons.shopping_cart_rounded,
      ),
      (
        tabIndex: 4,
        label: 'Profile',
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
      ),
    ];

    final navBackground = AppColors.navBg(context);
    final activeAccent = AppColors.accentText(context);
    final muted = AppColors.inkMuted(context);
    final primaryInk = AppColors.inkPrimary(context);
    final secondaryInk = AppColors.inkSecondary(context);

    return Container(
      decoration: BoxDecoration(
        color: navBackground,
        border: Border(
          top: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Row(
            children: [
              ...navTabs.map((item) {
                final active = item.tabIndex == currentIndex;
                final isCart = item.tabIndex == 2;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => onTabSelected(item.tabIndex),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: active ? 18 : 0,
                            height: 2.5,
                            margin: EdgeInsets.only(bottom: active ? 4 : 0),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryCtaGradient,
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Icon(
                                active ? item.activeIcon : item.icon,
                                size: 21,
                                color: active ? activeAccent : muted,
                              ),
                              if (isCart && cartCount > 0)
                                Positioned(
                                  top: -5,
                                  right: -8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.brandPrimary,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(
                                        color: navBackground,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      '$cartCount',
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
                          const SizedBox(height: 3),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: active
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: active ? primaryInk : muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              // 3-line Hamburger Menu Button pinned at the bottom bar
              Expanded(
                child: GestureDetector(
                  onTap: onMenuTap,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_rounded,
                          size: 21,
                          color: secondaryInk,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Menu',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: secondaryInk,
                          ),
                        ),
                      ],
                    ),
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
