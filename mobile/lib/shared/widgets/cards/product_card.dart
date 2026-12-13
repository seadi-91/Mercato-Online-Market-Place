import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';

/// Formats an ETB amount cleanly with thousands separators.
String formatEtb(double amount) {
  final intVal = amount.round().toString();
  final buf = StringBuffer();
  for (int i = 0; i < intVal.length; i++) {
    final posFromEnd = intVal.length - i;
    buf.write(intVal[i]);
    if (posFromEnd > 1 && posFromEnd % 3 == 1) {
      buf.write(',');
    }
  }
  return 'ETB ${buf.toString()}';
}

/// UI model representing a MercatoX marketplace product with HTTP photography.
class MobileProductItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final String shopName;
  final String marketZone;
  final String? badge;
  final String imageUrl;
  final List<String> galleryImages;
  final String description;
  final int stockCount;
  final String warranty;
  final String deliveryEstimate;
  final List<({String label, String value})> specifications;
  final List<Color> artworkGradient;

  const MobileProductItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.shopName,
    required this.marketZone,
    this.badge,
    required this.imageUrl,
    this.galleryImages = const [],
    this.description = '',
    this.stockCount = 16,
    this.warranty = 'MercatoX Escrow Verified',
    this.deliveryEstimate = 'Same-day in Addis Ababa',
    this.specifications = const [],
    required this.artworkGradient,
  });

  List<String> get allImages =>
      galleryImages.isNotEmpty ? galleryImages : [imageUrl];

  int? get discountPercent {
    if (originalPrice == null || originalPrice! <= price) return null;
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }
}

/// Real HTTP photo renderer with sleek gradient loading & offline fallback.
class ProductPhotoView extends StatelessWidget {
  final String imageUrl;
  final List<Color> placeholderColors;
  final BoxFit fit;

  const ProductPhotoView({
    super.key,
    required this.imageUrl,
    this.placeholderColors = const [
      AppColors.brandPrimary,
      AppColors.brandSecondary,
    ],
    this.fit = BoxFit.cover,
  });

  Widget _buildGradientPlaceholder({bool showSpinner = false}) {
    final c1 = placeholderColors.first;
    final c2 = placeholderColors.length > 1
        ? placeholderColors[1]
        : AppColors.authCardBg;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            c1.withValues(alpha: 0.28),
            AppColors.authCardBg,
            c2.withValues(alpha: 0.22),
          ],
        ),
      ),
      child: Center(
        child: showSpinner
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.brandSecondaryLight,
                ),
              )
            : Icon(
                Icons.shopping_bag_outlined,
                size: 24,
                color: Colors.white.withValues(alpha: 0.35),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _buildGradientPlaceholder(showSpinner: true);
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildGradientPlaceholder();
      },
    );
  }
}

/// Reusable MercatoX dark glassmorphic product card with live HTTP product photography.
class ProductCard extends StatelessWidget {
  final MobileProductItem product;
  final bool isFavorite;
  final int cartQuantity;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onAddToCart;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    this.cartQuantity = 0,
    required this.onFavoriteToggle,
    required this.onAddToCart,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final discount = product.discountPercent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceBg(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: cartQuantity > 0
                ? AppColors.accentText(context).withValues(alpha: 0.45)
                : AppColors.adaptiveBorderSubtle(context),
          ),
          boxShadow: AppColors.isDark(context)
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Full HTTP Product Image Header
            SizedBox(
              height: 114,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ProductPhotoView(
                    imageUrl: product.imageUrl,
                    placeholderColors: product.artworkGradient,
                  ),

                  // Bottom vignette gradient so badges stay readable over any photo
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.15),
                            Colors.transparent,
                            AppColors.authCardBg.withValues(alpha: 0.72),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Top-left Badge / Discount
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (discount != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6.5,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF43F5E), Color(0xFFE11D48)],
                              ),
                              borderRadius: BorderRadius.circular(7),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.error.withValues(alpha: 0.35),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: Text(
                              '-$discount%',
                              style: const TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          )
                        else if (product.badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6.5,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.brandPrimary.withValues(
                                alpha: 0.92,
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              product.badge!,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Top-right Favorite Heart
                  Positioned(
                    top: 7,
                    right: 7,
                    child: GestureDetector(
                      onTap: onFavoriteToggle,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isFavorite
                              ? AppColors.error.withValues(alpha: 0.88)
                              : Colors.black.withValues(alpha: 0.55),
                          border: Border.all(
                            color: isFavorite
                                ? Colors.white.withValues(alpha: 0.65)
                                : AppColors.borderHover,
                          ),
                        ),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 14.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Bottom-left Escrow chip
                  Positioned(
                    bottom: 6,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.brandRetail.withValues(alpha: 0.45),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: 10,
                            color: AppColors.brandRetailLight,
                          ),
                          SizedBox(width: 3),
                          Text(
                            'Escrow',
                            style: TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.brandRetailLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Product Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 7, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Market zone & rating
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.marketZone,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.accentText(context),
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.star_rounded,
                          size: 12,
                          color: AppColors.brandWholesaleLight,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.inkSecondary(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),

                    // Title
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkPrimary(context),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),

                    // Shop name
                    Row(
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          size: 11,
                          color: AppColors.brandPrimarySoft,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            product.shopName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Price + Add to Cart button
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (product.originalPrice != null)
                                Text(
                                  formatEtb(product.originalPrice!),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    color: AppColors.inkSubtle(context),
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              Text(
                                formatEtb(product.price),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.inkPrimary(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: onAddToCart,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryCtaGradient,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.brandPrimary.withValues(
                                        alpha: 0.35,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.add_shopping_cart_rounded,
                                  size: 15,
                                  color: Colors.white,
                                ),
                              ),
                              if (cartQuantity > 0)
                                Positioned(
                                  top: -5,
                                  right: -5,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4.5,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.brandRetail,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(
                                        color: AppColors.authCardBg,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      '$cartQuantity',
                                      style: const TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
