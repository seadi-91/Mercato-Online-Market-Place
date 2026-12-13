import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Full-screen Product Detail Page displaying all product photos (swipeable gallery,
/// interactive thumbnails, pinch-to-zoom viewer), specifications, merchant info, and cart actions.
class ProductDetailScreen extends StatefulWidget {
  final MobileProductItem product;
  final List<MobileProductItem> relatedProducts;
  final bool initialIsFavorite;
  final int initialCartQuantity;
  final ValueChanged<bool> onFavoriteChanged;
  final void Function(MobileProductItem product, int quantity) onAddToCart;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.relatedProducts,
    required this.initialIsFavorite,
    required this.initialCartQuantity,
    required this.onFavoriteChanged,
    required this.onAddToCart,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final PageController _galleryController;
  late bool _isFavorite;
  int _activeImageIndex = 0;
  int _selectedQty = 1;

  @override
  void initState() {
    super.initState();
    _galleryController = PageController();
    _isFavorite = widget.initialIsFavorite;
  }

  @override
  void dispose() {
    _galleryController.dispose();
    super.dispose();
  }

  void _selectImage(int index) {
    setState(() => _activeImageIndex = index);
    _galleryController.animateToPage(
      index,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onFavoriteChanged(_isFavorite);
  }

  void _openFullscreenGallery(int initialIndex) {
    final images = widget.product.allImages;
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.94),
      builder: (ctx) {
        return _FullscreenGalleryDialog(
          images: images,
          initialIndex: initialIndex,
          productName: widget.product.name,
          placeholderColors: widget.product.artworkGradient,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = product.allImages;
    final discount = product.discountPercent;
    final primaryColor = product.artworkGradient.first;
    final savings =
        (product.originalPrice != null && product.originalPrice! > product.price)
        ? product.originalPrice! - product.price
        : 0.0;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg(context),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Full-width Swipeable Hero Photo Gallery
                SliverToBoxAdapter(
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 300,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              PageView.builder(
                                controller: _galleryController,
                                itemCount: images.length,
                                onPageChanged: (idx) =>
                                    setState(() => _activeImageIndex = idx),
                                itemBuilder: (context, idx) {
                                  return GestureDetector(
                                    onTap: () => _openFullscreenGallery(idx),
                                    child: ProductPhotoView(
                                      imageUrl: images[idx],
                                      placeholderColors:
                                          product.artworkGradient,
                                    ),
                                  );
                                },
                              ),

                              // Subtle top & bottom gradient scrims for readability
                              IgnorePointer(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.black.withValues(alpha: 0.48),
                                        Colors.transparent,
                                        Colors.transparent,
                                        AppColors.scaffoldBg(context)
                                            .withValues(alpha: 0.85),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // Top Floating Bar (Back + Category + Favorite)
                              Positioned(
                                top: 10,
                                left: 14,
                                right: 14,
                                child: Row(
                                  children: [
                                    _FloatingCircleIconBtn(
                                      icon: Icons.arrow_back_rounded,
                                      onTap: () => Navigator.of(context).pop(),
                                    ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.56,
                                        ),
                                        borderRadius: BorderRadius.circular(99),
                                        border: Border.all(
                                          color: AppColors.borderHover,
                                        ),
                                      ),
                                      child: Text(
                                        product.category.toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.7,
                                          color: AppColors.brandSecondaryLight,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    _FloatingCircleIconBtn(
                                      icon: _isFavorite
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_border_rounded,
                                      iconColor: _isFavorite
                                          ? AppColors.errorLight
                                          : Colors.white,
                                      onTap: _toggleFavorite,
                                    ),
                                  ],
                                ),
                              ),

                              // Bottom-right Image Counter + Tap to Zoom badge
                              Positioned(
                                bottom: 12,
                                right: 14,
                                child: GestureDetector(
                                  onTap: () =>
                                      _openFullscreenGallery(_activeImageIndex),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(
                                        alpha: 0.68,
                                      ),
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(
                                        color: AppColors.borderHover,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.photo_library_outlined,
                                          size: 12,
                                          color: AppColors.brandSecondaryLight,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          '${_activeImageIndex + 1} / ${images.length}',
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        const Icon(
                                          Icons.zoom_in_rounded,
                                          size: 13,
                                          color: AppColors.textSecondary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Interactive All-Images Thumbnail Strip
                        if (images.length > 1)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Product Photos (${images.length})',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.inkMuted(context),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  height: 62,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: images.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(width: 10),
                                    itemBuilder: (context, idx) {
                                      final selected = idx == _activeImageIndex;
                                      return GestureDetector(
                                        onTap: () => _selectImage(idx),
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 180,
                                          ),
                                          width: 62,
                                          height: 62,
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              13,
                                            ),
                                            border: Border.all(
                                              width: selected ? 2 : 1,
                                              color: selected
                                                  ? AppColors.accentText(
                                                      context,
                                                    )
                                                  : AppColors.adaptiveBorder(
                                                      context,
                                                    ),
                                            ),
                                            boxShadow: selected
                                                ? [
                                                    BoxShadow(
                                                      color: AppColors
                                                          .brandSecondary
                                                          .withValues(
                                                            alpha: 0.30,
                                                          ),
                                                      blurRadius: 10,
                                                    ),
                                                  ]
                                                : null,
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            child: ProductPhotoView(
                                              imageUrl: images[idx],
                                              placeholderColors:
                                                  product.artworkGradient,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Main Product Information Body
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Badges Row (Stock + Discount + Tag)
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.brandRetail.withValues(
                                  alpha: 0.14,
                                ),
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: AppColors.brandRetail.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                              child: Text(
                                'In Stock (${product.stockCount} left)',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.brandRetailLight,
                                ),
                              ),
                            ),
                            if (discount != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.error.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: AppColors.error.withValues(
                                      alpha: 0.35,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Save $discount%',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.errorLight,
                                  ),
                                ),
                              ),
                            if (product.badge != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryColor.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: primaryColor.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  product.badge!,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.inkPrimary(context),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Product Name
                        Text(
                          product.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(context),
                            height: 1.25,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Rating & Review Summary
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: AppColors.brandWholesaleLight,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppColors.inkPrimary(context),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '(${product.reviewCount} verified buyer reviews) • ${product.marketZone}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.inkMuted(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Price Block
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.cardBg(context),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.adaptiveBorder(context),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'MercatoX Price',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        color: AppColors.inkMuted(context),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Wrap(
                                      spacing: 8,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          formatEtb(product.price),
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.inkPrimary(
                                              context,
                                            ),
                                          ),
                                        ),
                                        if (product.originalPrice != null)
                                          Text(
                                            formatEtb(product.originalPrice!),
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: AppColors.inkSubtle(
                                                context,
                                              ),
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (savings > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.brandRetail.withValues(
                                      alpha: 0.14,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: AppColors.brandRetail.withValues(
                                        alpha: 0.30,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Save ${formatEtb(savings)}',
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.brandRetailLight,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Verified Merchant & Delivery Card
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceBg(context),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.adaptiveBorderSubtle(context),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: primaryColor.withValues(
                                        alpha: 0.18,
                                      ),
                                      borderRadius: BorderRadius.circular(11),
                                    ),
                                    child: Icon(
                                      Icons.storefront_rounded,
                                      size: 20,
                                      color: primaryColor,
                                    ),
                                  ),
                                  const SizedBox(width: 11),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                product.shopName,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.inkPrimary(
                                                    context,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Icon(
                                              Icons.verified_rounded,
                                              size: 14,
                                              color: AppColors.accentText(
                                                context,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${product.marketZone} • Verified Merchant',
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
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 11,
                                ),
                                child: Divider(
                                  height: 1,
                                  color: AppColors.adaptiveBorderSubtle(
                                    context,
                                  ),
                                ),
                              ),
                              _MerchantFactRow(
                                icon: Icons.local_shipping_outlined,
                                text: product.deliveryEstimate,
                                color: AppColors.brandSecondaryLight,
                              ),
                              const SizedBox(height: 7),
                              _MerchantFactRow(
                                icon: Icons.workspace_premium_outlined,
                                text: product.warranty,
                                color: AppColors.brandWholesaleLight,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Product Description
                        Text(
                          'Product Details',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.description.isNotEmpty
                              ? product.description
                              : 'Authentic quality product offered by ${product.shopName} in ${product.marketZone}, Addis Ababa with full MercatoX Escrow buyer protection.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkSecondary(context),
                            height: 1.5,
                          ),
                        ),

                        // Key Specifications Table
                        if (product.specifications.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          Text(
                            'Specifications',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.cardBg(context),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.adaptiveBorder(context),
                              ),
                            ),
                            child: Column(
                              children: List.generate(
                                product.specifications.length,
                                (idx) {
                                  final spec = product.specifications[idx];
                                  final isLast =
                                      idx == product.specifications.length - 1;
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 11,
                                    ),
                                    decoration: BoxDecoration(
                                      border: isLast
                                          ? null
                                          : Border(
                                              bottom: BorderSide(
                                                color:
                                                    AppColors.adaptiveBorderSubtle(
                                                      context,
                                                    ),
                                              ),
                                            ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            spec.label,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.inkMuted(
                                                context,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            spec.value,
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.inkPrimary(
                                                context,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),

                        // Escrow Guarantee Callout
                        Container(
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: AppColors.brandRetail.withValues(
                              alpha: 0.09,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.brandRetail.withValues(
                                alpha: 0.28,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.verified_user_outlined,
                                size: 18,
                                color: AppColors.brandRetailLight,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Escrow Protected: Your Telebirr / Chapa payment stays locked until you inspect the item and share your SMS OTP.',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: AppColors.inkSecondary(context),
                                    height: 1.38,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Related Products in Same Category
                        if (widget.relatedProducts.isNotEmpty) ...[
                          const SizedBox(height: 22),
                          Text(
                            'More in ${product.category}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 256,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: widget.relatedProducts.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, idx) {
                                final rel = widget.relatedProducts[idx];
                                return SizedBox(
                                  width: 170,
                                  child: ProductCard(
                                    product: rel,
                                    isFavorite: false,
                                    onFavoriteToggle: () {},
                                    onAddToCart: () =>
                                        widget.onAddToCart(rel, 1),
                                    onTap: () {
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute<void>(
                                          builder: (_) => ProductDetailScreen(
                                            product: rel,
                                            relatedProducts: widget
                                                .relatedProducts
                                                .where((p) => p.id != rel.id)
                                                .toList(),
                                            initialIsFavorite: false,
                                            initialCartQuantity: 0,
                                            onFavoriteChanged: (_) {},
                                            onAddToCart: widget.onAddToCart,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sticky Bottom Quantity + Add to Cart Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: BoxDecoration(
              color: AppColors.cardBg(context),
              border: Border(
                top: BorderSide(color: AppColors.adaptiveBorder(context)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: AppColors.isDark(context) ? 0.45 : 0.08,
                  ),
                  blurRadius: 18,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldBg(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.adaptiveBorder(context),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: _selectedQty > 1
                              ? () => setState(() => _selectedQty--)
                              : null,
                          behavior: HitTestBehavior.opaque,
                          child: SizedBox(
                            width: 34,
                            height: 44,
                            child: Icon(
                              Icons.remove_rounded,
                              size: 16,
                              color: _selectedQty > 1
                                  ? AppColors.inkPrimary(context)
                                  : AppColors.inkSubtle(context),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '$_selectedQty',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _selectedQty < product.stockCount
                              ? () => setState(() => _selectedQty++)
                              : null,
                          behavior: HitTestBehavior.opaque,
                          child: SizedBox(
                            width: 34,
                            height: 44,
                            child: Icon(
                              Icons.add_rounded,
                              size: 16,
                              color: AppColors.accentText(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label:
                          'Add to Cart • ${formatEtb(product.price * _selectedQty)}',
                      leadingIcon: Icons.add_shopping_cart_rounded,
                      onPressed: () {
                        widget.onAddToCart(product, _selectedQty);
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingCircleIconBtn extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _FloatingCircleIconBtn({
    required this.icon,
    this.iconColor = Colors.white,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withValues(alpha: 0.58),
          border: Border.all(color: AppColors.borderHover),
        ),
        child: Icon(icon, size: 19, color: iconColor),
      ),
    );
  }
}

class _MerchantFactRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _MerchantFactRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: AppColors.inkSecondary(context),
            ),
          ),
        ),
      ],
    );
  }
}

class _FullscreenGalleryDialog extends StatefulWidget {
  final List<String> images;
  final int initialIndex;
  final String productName;
  final List<Color> placeholderColors;

  const _FullscreenGalleryDialog({
    required this.images,
    required this.initialIndex,
    required this.productName,
    required this.placeholderColors,
  });

  @override
  State<_FullscreenGalleryDialog> createState() =>
      _FullscreenGalleryDialogState();
}

class _FullscreenGalleryDialogState extends State<_FullscreenGalleryDialog> {
  late final PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${_index + 1}/${widget.images.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.brandSecondaryLight,
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: widget.images.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  return InteractiveViewer(
                    minScale: 1.0,
                    maxScale: 3.5,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: ProductPhotoView(
                              imageUrl: widget.images[i],
                              placeholderColors: widget.placeholderColors,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
