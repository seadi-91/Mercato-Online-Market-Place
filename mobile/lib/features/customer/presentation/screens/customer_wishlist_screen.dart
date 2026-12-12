import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../widgets/customer_demo_catalog.dart';
import 'product_detail_screen.dart';

/// Dedicated Customer Wishlist Page displaying all saved wishlist products
/// with individual trash delete, Clear All, individual Move to Cart, and
/// Move All to Cart actions (moving items to cart automatically removes them
/// from the wishlist).
class CustomerWishlistScreen extends StatefulWidget {
  final List<MobileProductItem> initialProducts;
  final Map<String, int> cartQuantities;
  final ValueChanged<String> onRemoveItem;
  final VoidCallback onClearAll;
  final void Function(MobileProductItem product, int quantity) onMoveToCart;
  final VoidCallback onMoveAllToCart;
  final VoidCallback onBrowseMarketplace;
  final VoidCallback? onOpenCart;

  const CustomerWishlistScreen({
    super.key,
    required this.initialProducts,
    required this.cartQuantities,
    required this.onRemoveItem,
    required this.onClearAll,
    required this.onMoveToCart,
    required this.onMoveAllToCart,
    required this.onBrowseMarketplace,
    this.onOpenCart,
  });

  @override
  State<CustomerWishlistScreen> createState() => _CustomerWishlistScreenState();
}

class _CustomerWishlistScreenState extends State<CustomerWishlistScreen> {
  late List<MobileProductItem> _items;
  late final Map<String, int> _localCartQuantities;

  @override
  void initState() {
    super.initState();
    _items = List<MobileProductItem>.from(widget.initialProducts);
    _localCartQuantities = Map<String, int>.from(widget.cartQuantities);
  }

  double get _totalWishlistValue =>
      _items.fold<double>(0, (sum, item) => sum + item.price);

  int get _localCartCount =>
      _localCartQuantities.values.fold<int>(0, (sum, qty) => sum + qty);

  void _showSnack(String message, {Color iconColor = AppColors.brandRetail}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded, size: 17, color: iconColor),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }

  void _removeSingle(MobileProductItem item) {
    setState(() {
      _items.removeWhere((p) => p.id == item.id);
    });
    widget.onRemoveItem(item.id);
    _showSnack(
      'Removed "${item.name}" from wishlist',
      iconColor: AppColors.errorLight,
    );
  }

  void _clearAll() {
    if (_items.isEmpty) return;
    setState(() {
      _items.clear();
    });
    widget.onClearAll();
    _showSnack('Cleared all wishlist items', iconColor: AppColors.errorLight);
  }

  void _moveSingleToCart(MobileProductItem item, {int qty = 1}) {
    setState(() {
      _items.removeWhere((p) => p.id == item.id);
      _localCartQuantities[item.id] = (_localCartQuantities[item.id] ?? 0) + qty;
    });
    widget.onMoveToCart(item, qty);
    _showSnack('Moved "${item.name}" from wishlist to cart');
  }

  void _moveAllToCart() {
    if (_items.isEmpty) return;
    final count = _items.length;
    setState(() {
      for (final item in _items) {
        _localCartQuantities[item.id] =
            (_localCartQuantities[item.id] ?? 0) + 1;
      }
      _items.clear();
    });
    widget.onMoveAllToCart();
    _showSnack('Moved $count item(s) to cart & cleared wishlist');
  }

  void _openProductDetail(MobileProductItem item) {
    final related = CustomerDemoCatalog.products
        .where((p) => p.category == item.category && p.id != item.id)
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(
          product: item,
          relatedProducts: related,
          initialIsFavorite: _items.any((p) => p.id == item.id),
          initialCartQuantity: _localCartQuantities[item.id] ?? 0,
          onFavoriteChanged: (fav) {
            if (!fav && mounted) {
              setState(() {
                _items.removeWhere((p) => p.id == item.id);
              });
              widget.onRemoveItem(item.id);
            }
          },
          onAddToCart: (prod, qty) {
            _moveSingleToCart(prod, qty: qty);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg(context),
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppColors.inkPrimary(context),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(
                'My Wishlist',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.inkPrimary(context),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: AppColors.error.withValues(alpha: 0.30),
                ),
              ),
              child: Text(
                '${_items.length}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: isDark ? AppColors.errorLight : AppColors.error,
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (_items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton.icon(
                onPressed: _clearAll,
                style: TextButton.styleFrom(
                  foregroundColor: isDark
                      ? AppColors.errorLight
                      : AppColors.error,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                icon: const Icon(Icons.delete_sweep_outlined, size: 17),
                label: const Text(
                  'Clear All',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _items.isEmpty
            ? Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.error.withValues(alpha: 0.30),
                          ),
                        ),
                        child: Icon(
                          Icons.favorite_border_rounded,
                          size: 32,
                          color: isDark
                              ? AppColors.errorLight
                              : AppColors.error,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Your Wishlist is Empty',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.inkPrimary(context),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Tap the heart icon on any product to save it here. Items moved to your cart are removed from your wishlist automatically.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.inkMuted(context),
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 220,
                        child: PrimaryButton(
                          label: 'Browse Marketplace',
                          leadingIcon: Icons.storefront_outlined,
                          onPressed: () {
                            Navigator.of(context).pop();
                            widget.onBrowseMarketplace();
                          },
                        ),
                      ),
                      if (widget.onOpenCart != null && _localCartCount > 0) ...[
                        const SizedBox(height: 10),
                        SizedBox(
                          width: 220,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context).pop();
                              widget.onOpenCart!();
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 44),
                              side: BorderSide(
                                color: accent.withValues(alpha: 0.45),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              foregroundColor: accent,
                            ),
                            icon: const Icon(
                              Icons.shopping_cart_outlined,
                              size: 17,
                            ),
                            label: Text(
                              'Go to Cart ($_localCartCount)',
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                itemCount: _items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, idx) {
                  final item = _items[idx];
                  return _WishlistItemCard(
                    item: item,
                    accentColor: accent,
                    onTap: () => _openProductDetail(item),
                    onMoveToCart: () => _moveSingleToCart(item),
                    onDelete: () => _removeSingle(item),
                  );
                },
              ),
      ),
      bottomNavigationBar: _items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.fromLTRB(16, 11, 16, 12),
              decoration: BoxDecoration(
                color: AppColors.cardBg(context),
                border: Border(
                  top: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: isDark ? 0.35 : 0.06,
                    ),
                    blurRadius: 14,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saved (${_items.length})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            formatEtb(_totalWishlistValue),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(13),
                      clipBehavior: Clip.antiAlias,
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryCtaGradient,
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.brandPrimary.withValues(
                                alpha: 0.30,
                              ),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: InkWell(
                          onTap: _moveAllToCart,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 12,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.shopping_cart_checkout_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Move All to Cart (${_items.length})',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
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

class _WishlistItemCard extends StatelessWidget {
  final MobileProductItem item;
  final Color accentColor;
  final VoidCallback onTap;
  final VoidCallback onMoveToCart;
  final VoidCallback onDelete;

  const _WishlistItemCard({
    required this.item,
    required this.accentColor,
    required this.onTap,
    required this.onMoveToCart,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final trashColor = isDark ? AppColors.errorLight : AppColors.error;
    final discount = item.discountPercent;

    return Material(
      color: AppColors.surfaceBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      elevation: isDark ? 0 : 1,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Sleek Thumbnail with optional discount pill
              Stack(
                children: [
                  Container(
                    width: 82,
                    height: 82,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: item.artworkGradient.first.withValues(alpha: 0.14),
                      border: Border.all(
                        color: AppColors.adaptiveBorderSubtle(context),
                      ),
                    ),
                    child: ProductPhotoView(
                      imageUrl: item.imageUrl,
                      placeholderColors: item.artworkGradient,
                    ),
                  ),
                  if (discount != null)
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '-$discount%',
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
              const SizedBox(width: 12),

              // Product Info + Top-Right Trash & Bottom-Right Cart Icon Only
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            '${item.category} • ${item.shopName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Tooltip(
                          message: 'Remove from wishlist',
                          child: Material(
                            color: AppColors.error.withValues(alpha: 0.10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                              side: BorderSide(
                                color: AppColors.error.withValues(alpha: 0.28),
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: onDelete,
                              child: SizedBox(
                                width: 30,
                                height: 30,
                                child: Icon(
                                  Icons.delete_outline_rounded,
                                  size: 16,
                                  color: trashColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkPrimary(context),
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                formatEtb(item.price),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: accentColor,
                                ),
                              ),
                              if (item.originalPrice != null)
                                Text(
                                  formatEtb(item.originalPrice!),
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: AppColors.inkSubtle(context),
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Tooltip(
                          message: 'Move to cart',
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(11),
                            clipBehavior: Clip.antiAlias,
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryCtaGradient,
                                borderRadius: BorderRadius.circular(11),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.brandPrimary.withValues(
                                      alpha: 0.28,
                                    ),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: InkWell(
                                onTap: onMoveToCart,
                                child: const SizedBox(
                                  width: 36,
                                  height: 36,
                                  child: Icon(
                                    Icons.add_shopping_cart_rounded,
                                    size: 17,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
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
      ),
    );
  }
}

