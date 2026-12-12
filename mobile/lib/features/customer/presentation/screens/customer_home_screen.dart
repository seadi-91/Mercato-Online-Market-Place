import 'package:material_ui/material_ui.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../widgets/customer_bottom_nav.dart';
import '../widgets/customer_demo_catalog.dart';
import '../widgets/customer_hero_banner.dart';
import '../widgets/customer_home_app_bar.dart';

/// Modern Mobile Application Home Page for logged-in Customers (`customer@gmail.com`).
class CustomerHomeScreen extends StatefulWidget {
  final String customerEmail;

  const CustomerHomeScreen({
    super.key,
    this.customerEmail = 'customer@gmail.com',
  });

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  static const List<String> _addisZones = [
    'Bole, Addis Ababa',
    'Mercato Wholesale Hub',
    'Piassa City Center',
    'Megenagna Trade Zone',
    'Sarbet & Old Airport',
    'CMC & Ayat',
  ];

  final _searchController = TextEditingController();

  int _currentTabIndex = 0; // 0: Home, 1: Explore, 2: Cart, 3: Orders, 4: Profile
  String _selectedZone = _addisZones.first;
  String _selectedCategory = 'ALL';
  String _searchQuery = '';
  final Set<String> _favoriteIds = {'prod-1', 'prod-2'};
  final Map<String, int> _cartQuantities = {'prod-1': 1};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _totalCartCount =>
      _cartQuantities.values.fold<int>(0, (sum, q) => sum + q);

  List<MobileProductItem> get _filteredProducts {
    final q = _searchQuery.trim().toLowerCase();
    return CustomerDemoCatalog.products.where((p) {
      final matchesCat =
          _selectedCategory == 'ALL' || p.category == _selectedCategory;
      final matchesQuery =
          q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.shopName.toLowerCase().contains(q) ||
          p.marketZone.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();
  }

  void _showToast(String message, {Color iconColor = AppColors.brandRetailLight}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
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

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }

  void _addToCart(MobileProductItem product) {
    setState(() {
      _cartQuantities[product.id] = (_cartQuantities[product.id] ?? 0) + 1;
    });
    _showToast('Added "${product.name}" to cart');
  }

  void _showZoneSelectorSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.authCardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.borderDefault),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Delivery Zone',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose your Addis Ababa delivery hub for accurate shipping times.',
                  style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                ),
                const SizedBox(height: 14),
                ..._addisZones.map((zone) {
                  final selected = zone == _selectedZone;
                  return ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    tileColor: selected
                        ? AppColors.brandSecondary.withValues(alpha: 0.10)
                        : Colors.transparent,
                    leading: Icon(
                      Icons.location_on_rounded,
                      size: 18,
                      color: selected
                          ? AppColors.brandSecondaryLight
                          : AppColors.textMuted,
                    ),
                    title: Text(
                      zone,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                      ),
                    ),
                    trailing: selected
                        ? const Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: AppColors.brandSecondaryLight,
                          )
                        : null,
                    onTap: () {
                      setState(() => _selectedZone = zone);
                      Navigator.of(ctx).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showProductDetailSheet(MobileProductItem product) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.authCardBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.borderDefault),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: LinearGradient(
                          colors: [
                            product.artworkGradient.first.withValues(alpha: 0.35),
                            product.artworkGradient.last.withValues(alpha: 0.15),
                          ],
                        ),
                        border: Border.all(
                          color: product.artworkGradient.first.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                      child: Icon(
                        product.artworkIcon,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.category.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandSecondaryLight,
                              letterSpacing: 0.7,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      size: 14,
                      color: AppColors.brandPrimarySoft,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${product.shopName} • ${product.marketZone}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: AppColors.brandRetail.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.brandRetail.withValues(alpha: 0.25),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        size: 16,
                        color: AppColors.brandRetailLight,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Funds remain locked in MercatoX Escrow until parcel inspection & SMS OTP confirmation.',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Price',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                        Text(
                          'ETB ${product.price.round()}',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: PrimaryButton(
                        label: 'Add to Cart',
                        leadingIcon: Icons.add_shopping_cart_rounded,
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          _addToCart(product);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          // Subtle top Indigo/Cyan ambient radial glow matching AuthShell
          Positioned(
            top: -110,
            left: -40,
            right: -40,
            height: 300,
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.35),
                    radius: 0.95,
                    colors: [
                      AppColors.brandPrimaryLight.withValues(alpha: 0.16),
                      AppColors.brandSecondary.withValues(alpha: 0.08),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: IndexedStack(
              index: _currentTabIndex,
              children: [
                _buildHomeFeedTab(),
                _buildExploreTab(),
                _buildCartTab(),
                _buildOrdersTab(),
                _buildProfileTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomerBottomNav(
        currentIndex: _currentTabIndex,
        cartCount: _totalCartCount,
        onTabSelected: (index) => setState(() => _currentTabIndex = index),
      ),
    );
  }

  // =========================================================================
  // TAB 0: MODERN MOBILE HOME FEED
  // =========================================================================
  Widget _buildHomeFeedTab() {
    final products = _filteredProducts;
    final flashDeals = CustomerDemoCatalog.products.take(4).toList();

    return CustomScrollView(
      slivers: [
        // Top Brand & Location Bar
        SliverToBoxAdapter(
          child: CustomerHomeAppBar(
            customerEmail: widget.customerEmail,
            selectedZone: _selectedZone,
            wishlistCount: _favoriteIds.length,
            onZoneTap: _showZoneSelectorSheet,
            onWishlistTap: () => _showToast(
              'You have ${_favoriteIds.length} saved items in Favorites',
              iconColor: AppColors.errorLight,
            ),
            onNotificationTap: () => _showToast(
              'Order MX-2026-9041 is out for delivery in $_selectedZone',
              iconColor: AppColors.brandSecondaryLight,
            ),
          ),
        ),

        // Modern Search Bar
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child: _SearchPillBar(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              onClear: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
              },
              onFilterTap: () => setState(() => _currentTabIndex = 1),
            ),
          ),
        ),

        // Swipeable Hero Carousel
        SliverToBoxAdapter(
          child: CustomerHeroBanner(
            onShopNow: () => setState(() => _currentTabIndex = 1),
            onCardPromoTap: () => _showToast(
              'MercatoX Virtual Card: Earn instant cashback on Telebirr & Chapa!',
              iconColor: AppColors.brandRetailLight,
            ),
          ),
        ),

        // Trust & Payment Value Strip
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: _TrustFeatureStrip(),
          ),
        ),

        // Shop by Department Horizontal Strip
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 14, bottom: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: 'Browse Departments',
                  actionLabel: 'See All',
                  onAction: () => setState(() => _currentTabIndex = 1),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: CustomerDemoCatalog.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, idx) {
                      final cat = CustomerDemoCatalog.categories[idx];
                      final selected = _selectedCategory == cat.id;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedCategory = cat.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? cat.color.withValues(alpha: 0.20)
                                : AppColors.authCardBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? cat.color.withValues(alpha: 0.75)
                                  : AppColors.borderDefault,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                cat.icon,
                                size: 15,
                                color: selected
                                    ? cat.color
                                    : AppColors.textMuted,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                cat.label,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // Flash Deals Horizontal Carousel
        if (_selectedCategory == 'ALL' && _searchQuery.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(
                    title: 'Daily Deals & Flash Sales',
                    badgeText: 'LIVE',
                    actionLabel: 'Explore',
                    onAction: () => setState(() => _currentTabIndex = 1),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 238,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: flashDeals.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, idx) {
                        final item = flashDeals[idx];
                        return SizedBox(
                          width: 168,
                          child: ProductCard(
                            product: item,
                            isFavorite: _favoriteIds.contains(item.id),
                            onFavoriteToggle: () => _toggleFavorite(item.id),
                            onAddToCart: () => _addToCart(item),
                            onTap: () => _showProductDetailSheet(item),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Curated Marketplace Header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 18, 0, 10),
            child: _SectionHeader(
              title: _selectedCategory == 'ALL'
                  ? 'Latest Marketplace Picks'
                  : '$_selectedCategory Picks',
              actionLabel: '${products.length} items',
              onAction: () => setState(() => _currentTabIndex = 1),
            ),
          ),
        ),

        // 2-Column Product Grid
        if (products.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 28),
              child: Center(
                child: Text(
                  'No products match your search or category filter.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.70,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = products[index];
                return ProductCard(
                  product: item,
                  isFavorite: _favoriteIds.contains(item.id),
                  onFavoriteToggle: () => _toggleFavorite(item.id),
                  onAddToCart: () => _addToCart(item),
                  onTap: () => _showProductDetailSheet(item),
                );
              }, childCount: products.length),
            ),
          ),

        // MercatoX Loyalty Card Promo Footer Banner
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
            child: _MercatoXCardBanner(
              onTap: () => _showToast(
                'MercatoX Virtual Card gives instant cashback rewards!',
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // TAB 1: EXPLORE / ALL CATEGORIES
  // =========================================================================
  Widget _buildExploreTab() {
    final products = _filteredProducts;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Explore Marketplace',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.brandPrimary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: AppColors.brandPrimaryLight.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  '${products.length} Items',
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: _SearchPillBar(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v),
            onClear: () {
              _searchController.clear();
              setState(() => _searchQuery = '');
            },
            onFilterTap: () {},
          ),
        ),
        SizedBox(
          height: 38,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: CustomerDemoCatalog.categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final cat = CustomerDemoCatalog.categories[idx];
              final selected = _selectedCategory == cat.id;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat.id),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: selected
                        ? cat.color.withValues(alpha: 0.22)
                        : AppColors.authCardBg,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: selected ? cat.color : AppColors.borderDefault,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      cat.label,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? AppColors.textPrimary
                            : AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.70,
            ),
            itemCount: products.length,
            itemBuilder: (context, idx) {
              final item = products[idx];
              return ProductCard(
                product: item,
                isFavorite: _favoriteIds.contains(item.id),
                onFavoriteToggle: () => _toggleFavorite(item.id),
                onAddToCart: () => _addToCart(item),
                onTap: () => _showProductDetailSheet(item),
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // TAB 2: SHOPPING CART
  // =========================================================================
  Widget _buildCartTab() {
    final cartEntries = _cartQuantities.entries
        .where((e) => e.value > 0)
        .map((e) {
          final prod = CustomerDemoCatalog.products.firstWhere(
            (p) => p.id == e.key,
          );
          return (product: prod, qty: e.value);
        })
        .toList();

    final subtotal = cartEntries.fold<double>(
      0,
      (sum, entry) => sum + entry.product.price * entry.qty,
    );
    final freeDelivery = subtotal >= 5000;
    final deliveryFee = cartEntries.isEmpty || freeDelivery ? 0.0 : 180.0;
    final total = subtotal + deliveryFee;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Shopping Cart',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Text(
                '$_totalCartCount item(s)',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brandSecondaryLight,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: cartEntries.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.shopping_cart_outlined,
                          size: 46,
                          color: AppColors.textSubtle,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Your cart is empty',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Browse authentic Ethiopian products on Home to add items.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: 200,
                          child: PrimaryButton(
                            label: 'Browse Marketplace',
                            onPressed: () =>
                                setState(() => _currentTabIndex = 0),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  children: [
                    ...cartEntries.map((entry) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.authCardBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.borderDefault),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: entry.product.artworkGradient.first
                                    .withValues(alpha: 0.20),
                              ),
                              child: Icon(
                                entry.product.artworkIcon,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'ETB ${entry.product.price.round()}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.brandSecondaryLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _QtyButton(
                                  icon: Icons.remove_rounded,
                                  onTap: () {
                                    setState(() {
                                      final next = entry.qty - 1;
                                      if (next <= 0) {
                                        _cartQuantities.remove(entry.product.id);
                                      } else {
                                        _cartQuantities[entry.product.id] = next;
                                      }
                                    });
                                  },
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                  ),
                                  child: Text(
                                    '${entry.qty}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                _QtyButton(
                                  icon: Icons.add_rounded,
                                  onTap: () {
                                    setState(() {
                                      _cartQuantities[entry.product.id] =
                                          entry.qty + 1;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.authCardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderDefault),
                      ),
                      child: Column(
                        children: [
                          _CartSummaryLine(
                            label: 'Subtotal',
                            value: 'ETB ${subtotal.round()}',
                          ),
                          const SizedBox(height: 6),
                          _CartSummaryLine(
                            label: 'Delivery ($_selectedZone)',
                            value: freeDelivery
                                ? 'Free'
                                : 'ETB ${deliveryFee.round()}',
                            valueColor: freeDelivery
                                ? AppColors.brandRetailLight
                                : AppColors.textPrimary,
                          ),
                          const Divider(
                            color: AppColors.borderDefault,
                            height: 18,
                          ),
                          _CartSummaryLine(
                            label: 'Total (Escrow Secured)',
                            value: 'ETB ${total.round()}',
                            isBold: true,
                          ),
                          const SizedBox(height: 14),
                          PrimaryButton(
                            label: 'Proceed to Chapa / Telebirr Checkout',
                            trailingIcon: Icons.arrow_forward_rounded,
                            onPressed: () => _showToast(
                              'Checkout preview for ETB ${total.round()} ready!',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  // =========================================================================
  // TAB 3: CUSTOMER ORDERS & ESCROW TRACKING
  // =========================================================================
  Widget _buildOrdersTab() {
    const orders = [
      (
        number: 'MX-2026-9041',
        title: 'Yirgacheffe Specialty Coffee (2kg)',
        status: 'IN TRANSIT',
        escrow: 'ESCROW HELD',
        amount: 'ETB 2,450',
        otp: 'OTP: 4829',
        color: AppColors.brandSecondary,
      ),
      (
        number: 'MX-2026-8812',
        title: 'Traditional Clay Jebena Ceremony Set',
        status: 'DELIVERED',
        escrow: 'RELEASED',
        amount: 'ETB 4,500',
        otp: 'Completed',
        color: AppColors.brandRetail,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const Text(
          'My Orders & Escrow',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Track shipments and share your 4-digit SMS OTP on delivery.',
          style: TextStyle(fontSize: 12, color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),
        ...orders.map((ord) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.authCardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderDefault),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ord.number,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: ord.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: ord.color.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        ord.status,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: ord.color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  ord.title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ord.amount,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.glassLight,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.borderDefault),
                          ),
                          child: Text(
                            ord.escrow,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          ord.otp,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: ord.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  // =========================================================================
  // TAB 4: CUSTOMER PROFILE & SIGN OUT
  // =========================================================================
  Widget _buildProfileTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.authCardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderDefault),
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  gradient: AppColors.brandLogoGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.person_rounded,
                  size: 28,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Verified Customer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.customerEmail,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.brandSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _selectedZone,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        _ProfileOptionTile(
          icon: Icons.location_on_outlined,
          title: 'Delivery Address',
          subtitle: _selectedZone,
          onTap: _showZoneSelectorSheet,
        ),
        _ProfileOptionTile(
          icon: Icons.favorite_border_rounded,
          title: 'Saved Favorites',
          subtitle: '${_favoriteIds.length} saved products',
          onTap: () => setState(() => _currentTabIndex = 0),
        ),
        _ProfileOptionTile(
          icon: Icons.credit_card_outlined,
          title: 'MercatoX Virtual Card & Payments',
          subtitle: 'Telebirr, Chapa & CBE Birr',
          onTap: () => _showToast('Payment methods configured for Ethiopia'),
        ),
        _ProfileOptionTile(
          icon: Icons.shield_outlined,
          title: 'Escrow Protection Guarantee',
          subtitle: '100% buyer protection active',
          onTap: () => _showToast('Escrow buyer protection is active'),
        ),
        const SizedBox(height: 18),

        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(RouteNames.login);
          },
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 46),
            side: BorderSide(color: AppColors.error.withValues(alpha: 0.45)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            foregroundColor: AppColors.errorLight,
          ),
          icon: const Icon(Icons.logout_rounded, size: 18),
          label: const Text(
            'Sign Out',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// SUPPORTING HOME WIDGETS
// =========================================================================

class _SearchPillBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final VoidCallback onFilterTap;

  const _SearchPillBar({
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.authCardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          const Icon(
            Icons.search_rounded,
            size: 19,
            color: AppColors.brandSecondaryLight,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Search coffee, electronics, Habesha Kemis...',
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSubtle,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(
                Icons.close_rounded,
                size: 16,
                color: AppColors.textMuted,
              ),
              onPressed: onClear,
            )
          else
            IconButton(
              icon: const Icon(
                Icons.tune_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
              onPressed: onFilterTap,
            ),
        ],
      ),
    );
  }
}

class _TrustFeatureStrip extends StatelessWidget {
  const _TrustFeatureStrip();

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        icon: Icons.local_shipping_outlined,
        label: 'Fast Addis Delivery',
        color: AppColors.brandSecondaryLight,
      ),
      (
        icon: Icons.verified_user_outlined,
        label: '100% Escrow Safe',
        color: AppColors.brandRetailLight,
      ),
      (
        icon: Icons.account_balance_wallet_outlined,
        label: 'Telebirr & Chapa',
        color: AppColors.brandPrimarySoft,
      ),
    ];

    return Row(
      children: List.generate(items.length, (i) {
        final item = items[i];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < items.length - 1 ? 8 : 0),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.authCardBg,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.borderDefault),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 13, color: item.color),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? badgeText;
  final String actionLabel;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    this.badgeText,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                if (badgeText != null) ...[
                  const SizedBox(width: 7),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: AppColors.error.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      badgeText!,
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.errorLight,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandSecondaryLight,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: AppColors.brandSecondaryLight,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MercatoXCardBanner extends StatelessWidget {
  final VoidCallback onTap;

  const _MercatoXCardBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E1B4B),
              AppColors.authCardBg,
              Color(0xFF083344),
            ],
          ),
          border: Border.all(
            color: AppColors.brandPrimaryLight.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.primaryCtaGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.credit_card_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MercatoX Loyalty & Cashback Card',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Instant checkout across Ethiopian merchants with exclusive cashback perks.',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: AppColors.brandSecondaryLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.glassLight,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Icon(icon, size: 15, color: AppColors.textPrimary),
      ),
    );
  }
}

class _CartSummaryLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _CartSummaryLine({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isBold ? 13 : 12,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: isBold ? AppColors.textPrimary : AppColors.textMuted,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 15 : 12.5,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.authCardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.borderDefault),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.glassLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.brandSecondaryLight),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          ),
          trailing: const Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
