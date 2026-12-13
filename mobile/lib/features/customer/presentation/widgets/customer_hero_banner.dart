import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Swipeable Hero Banner Carousel powered strictly by live HTTP imagery.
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
      String imageUrl,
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
      imageUrl:
          'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=1000&auto=format&fit=crop&q=80',
      isCardSlide: false,
    ),
    (
      tag: 'DAILY FLASH DEALS',
      title: 'Up to 25% Off Electronics & Smart Devices',
      subtitle:
          'Verified Bole & Mercato electronics storefronts with official warranties.',
      cta: 'Explore Deals',
      colors: [AppColors.brandWholesale, Color(0xFFEA580C)],
      imageUrl:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=1000&auto=format&fit=crop&q=80',
      isCardSlide: false,
    ),
    (
      tag: 'ARTISAN HERITAGE & PERKS',
      title: 'Specialty Buna, Leather Crafts & Virtual Card',
      subtitle:
          'Shop verified Ethiopian makers & earn instant cashback on every purchase.',
      cta: 'View Card Perks',
      colors: [AppColors.brandRetail, Color(0xFF0D9488)],
      imageUrl:
          'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=1000&auto=format&fit=crop&q=80',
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
          height: 196,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _slides.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              final slide = _slides[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: slide.colors.first.withValues(alpha: 0.48),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: slide.colors.first.withValues(alpha: 0.22),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Live HTTP Hero Background Photograph
                      ProductPhotoView(
                        imageUrl: slide.imageUrl,
                        placeholderColors: slide.colors,
                      ),

                      // Multi-stop sleek dark scrim so typography pops
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              const Color(0xFF0B0B16).withValues(alpha: 0.96),
                              AppColors.authCardBg.withValues(alpha: 0.80),
                              slide.colors.first.withValues(alpha: 0.22),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3.5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.55),
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: slide.colors.last.withValues(
                                    alpha: 0.65,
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
                                fontSize: 16.5,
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
                                height: 1.32,
                              ),
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: slide.isCardSlide
                                  ? widget.onCardPromoTap
                                  : widget.onShopNow,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white,
                                      Colors.white.withValues(alpha: 0.92),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.30,
                                      ),
                                      blurRadius: 10,
                                    ),
                                  ],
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
                                    const SizedBox(width: 5),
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
              width: active ? 24 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99),
                gradient: active ? AppColors.primaryCtaGradient : null,
                color: active ? null : AppColors.borderHover,
              ),
            );
          }),
        ),
      ],
    );
  }
}
