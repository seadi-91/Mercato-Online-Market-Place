import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Glowing story-ring highlights with HTTP circular product photos.
class CustomerStoriesStrip extends StatelessWidget {
  final List<
    ({
      String id,
      String title,
      String categoryFilter,
      String imageUrl,
      List<Color> colors,
      String badge,
    })
  >
  stories;
  final String activeCategory;
  final ValueChanged<String> onStoryTap;

  const CustomerStoriesStrip({
    super.key,
    required this.stories,
    required this.activeCategory,
    required this.onStoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final scaffoldColor = AppColors.scaffoldBg(context);

    return SizedBox(
      height: 92,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: stories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, idx) {
          final s = stories[idx];
          final isActive =
              s.categoryFilter != 'ALL' && activeCategory == s.categoryFilter;

          return GestureDetector(
            onTap: () => onStoryTap(s.categoryFilter),
            child: SizedBox(
              width: 64,
              child: Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        padding: const EdgeInsets.all(2.3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: s.colors,
                          ),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: s.colors.first.withValues(alpha: 0.45),
                                    blurRadius: 12,
                                  ),
                                ]
                              : null,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(1.5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: scaffoldColor,
                          ),
                          child: ClipOval(
                            child: ProductPhotoView(
                              imageUrl: s.imageUrl,
                              placeholderColors: s.colors,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -3,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: s.colors.first,
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(
                                color: scaffoldColor,
                                width: 1.4,
                              ),
                            ),
                            child: Text(
                              s.badge,
                              style: const TextStyle(
                                fontSize: 7.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? AppColors.inkPrimary(context)
                          : AppColors.inkSecondary(context),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Horizontal Verified Ethiopian Merchant Stores carousel with live HTTP store imagery.
class CustomerFeaturedStoresRow extends StatelessWidget {
  final List<
    ({
      String name,
      String zone,
      double rating,
      String specialty,
      Color accent,
      String imageUrl,
      String categoryFilter,
    })
  >
  stores;
  final ValueChanged<({String name, String categoryFilter})> onStoreTap;

  const CustomerFeaturedStoresRow({
    super.key,
    required this.stores,
    required this.onStoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    return SizedBox(
      height: 104,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: stores.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, idx) {
          final store = stores[idx];
          return GestureDetector(
            onTap: () => onStoreTap((
              name: store.name,
              categoryFilter: store.categoryFilter,
            )),
            child: Container(
              width: 226,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: AppColors.surfaceBg(context),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: store.accent.withValues(alpha: isDark ? 0.28 : 0.35),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: store.accent.withValues(alpha: 0.45),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ProductPhotoView(
                      imageUrl: store.imageUrl,
                      placeholderColors: [
                        store.accent,
                        AppColors.cardBg(context),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                store.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.inkPrimary(context),
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.verified_rounded,
                              size: 12,
                              color: AppColors.accentText(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          store.specialty,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 12,
                              color: AppColors.brandWholesaleLight,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '${store.rating}',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.inkPrimary(context),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '• ${store.zone}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 9.5,
                                  color: AppColors.accentText(context),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
