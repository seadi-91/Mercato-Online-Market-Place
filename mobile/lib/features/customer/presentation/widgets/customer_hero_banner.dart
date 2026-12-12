import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

/// Swipeable Hero Banner Carousel mirroring MercatoX homepage deals & escrow branding.
class CustomerHeroBanner extends StatefulWidget {
  final VoidCallback onShopNow;
  final VoidCallback onCardPromoTap;

  const CustomerHeroBanner({
    super.key,
    required this.onShopNow,
    required this.onCardPromoTap,
  });

  @override
  State<CustomerHeroBanner> createState() => _CustomerHeroBannerState();
}

class _CustomerHeroBannerState extends State<CustomerHeroBanner> {
  final PageController _pageController = PageController(viewportFraction: 1.0);
  int _currentPage = 0;

  static const List<
    ({
      String tag,
      String title,
      String subtitle,
      String cta,
      List<Color> colors,
      IconData icon,
      bool isCardSlide,
    })
  >
  _slides = [
    (
      tag: '100% ESCROW PROTECTED',
      title: "Source Direct from Ethiopia's Top Merchants",
      subtitle:
          'Fast Addis Ababa delivery & safe Telebirr / Chapa checkout with SMS OTP release.',
      cta: 'Shop Marketplace',
      colors: [AppColors.brandPrimary, AppColors.brandSecondary],
      icon: Icons.verified_user_rounded,
      isCardSlide: false,
    ),
    (
      tag: 'DAILY FLASH DEALS',
      title: 'Up to 25% Off Electronics & Smart Devices',
      subtitle:
          'Verified Bole & Mercato electronics storefronts with official warranties.',
      cta: 'Explore Deals',
      colors: [AppColors.brandWholesale, Color(0xFFEA580C)],
      icon: Icons.bolt_rounded,
      isCardSlide: false,
    ),
    (
      tag: 'MERCATOX VIRTUAL CARD',
      title: 'Instant Cashback & Seamless Checkout',
      subtitle:
          'Pay effortlessly across all stores and earn cashback rewards on every order.',
      cta: 'View Card Perks',
      colors: [AppColors.brandRetail, Color(0xFF0D9488)],
      icon: Icons.credit_card_rounded,
      isCardSlide: true,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 178,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _slides.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              final slide = _slides[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        slide.colors.first.withValues(alpha: 0.34),
                        slide.colors.last.withValues(alpha: 0.16),
                        AppColors.authCardBg,
                      ],
                    ),
                    border: Border.all(
                      color: slide.colors.first.withValues(alpha: 0.42),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: slide.colors.first.withValues(alpha: 0.16),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: slide.colors.last.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                              ),
                              child: Text(
                                slide.tag,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              slide.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                                height: 1.2,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              slide.subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10.5,
                                color: AppColors.textSecondary,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 10),
                            GestureDetector(
                              onTap: slide.isCardSlide
                                  ? widget.onCardPromoTap
                                  : widget.onShopNow,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5.5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      slide.cta,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.backgroundDark,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 13,
                                      color: AppColors.backgroundDark,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: slide.colors.last.withValues(alpha: 0.40),
                          ),
                        ),
                        child: Icon(
                          slide.icon,
                          size: 32,
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),

        // Smooth Page Indicator Dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_slides.length, (i) {
            final active = _currentPage == i;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: active ? 20 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99),
                gradient: active ? AppColors.primaryCtaGradient : null,
                color: active ? null : Colors.white.withValues(alpha: 0.20),
              ),
            );
          }),
        ),
      ],
    );
  }
}
