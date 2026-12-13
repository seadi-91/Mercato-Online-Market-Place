import 'package:material_ui/material_ui.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../models/customer_order_record.dart';
import '../utils/order_receipt_pdf_service.dart';
import '../widgets/customer_bottom_nav.dart';
import '../widgets/customer_cart_view.dart';
import '../widgets/customer_demo_catalog.dart';
import '../widgets/customer_hero_banner.dart';
import '../widgets/customer_home_app_bar.dart';
<<<<<<< Updated upstream
import '../widgets/customer_sidebar_drawer.dart';
import '../widgets/customer_stories_and_actions.dart';
import 'customer_checkout_screen.dart';
=======
import '../widgets/customer_orders_view.dart';
import '../widgets/customer_profile_view.dart';
import '../widgets/customer_sidebar_drawer.dart';
import '../widgets/customer_stories_and_actions.dart';
import 'customer_checkout_screen.dart';
import 'customer_order_detail_screen.dart';
import 'customer_order_receipt_screen.dart';
import 'customer_settings_screen.dart';
import 'customer_wishlist_screen.dart';
>>>>>>> Stashed changes
import 'product_detail_screen.dart';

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

  static const List<({String id, String label, IconData icon})>
  _paymentMethods = [
    (id: 'TELEBIRR', label: 'Telebirr', icon: Icons.phone_android_rounded),
    (id: 'CHAPA', label: 'Chapa', icon: Icons.credit_card_rounded),
    (id: 'CBE', label: 'CBE Birr', icon: Icons.account_balance_rounded),
  ];

  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _searchController = TextEditingController();

  int _currentTabIndex = 0; // 0: Home, 1: Explore, 2: Cart, 3: Orders, 4: Profile
  String _selectedZone = _addisZones.first;
  String _selectedLanguage = 'English';
  String _selectedCategory = 'ALL';
  String _selectedPaymentMethod = 'TELEBIRR';
  String _searchQuery = '';
  String? _appliedPromoCode;
  int _unreadNotifications = 2;
  bool _pushNotificationsEnabled = true;
  bool _smsOtpAlertsEnabled = true;
  final Set<String> _favoriteIds = {'prod-elec-1', 'prod-agri-1'};
  final Map<String, int> _cartQuantities = {'prod-agri-1': 1};
  final List<CustomerOrderRecord> _orders = [
    CustomerOrderRecord(
      number: 'MX-2026-9041',
      title: 'Yirgacheffe Specialty Coffee (2kg)',
      status: 'IN TRANSIT',
      paymentStatus: 'PAID • ESCROW HELD',
      escrowStatus: 'ESCROW HELD',
      paymentMethod: 'Telebirr SuperApp',
      deliveryAddress: 'Bole Medhanialem, Woreda 03, Addis Ababa',
      deliverySpeed: 'Same-Day Express Courier',
      timeWindow: 'Morning (9:00 AM - 12:00 PM)',
      landmark: 'Near Edna Mall, Cameroon St.',
      recipientName: 'Dawit Kebede',
      recipientPhone: '+251 911 234 567',
      orderDate: 'Dec 12, 2026 • 10:15 AM',
      createdAt: DateTime(2026, 12, 12, 10, 15),
      otp: 'OTP: 4829',
      subtotal: 2450,
      deliveryFee: 0,
      discount: 0,
      totalAmount: 2450,
      statusColor: AppColors.brandSecondary,
      items: const [
        CustomerOrderItem(
          name: 'Yirgacheffe Specialty Coffee (2kg)',
          qty: 1,
          unitPrice: 2450,
          shopName: 'Kaffa Highland Roasters',
          marketZone: 'Mercato Wholesale Hub',
          imageUrl:
              'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop&q=80',
          galleryImages: [
            'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop&q=80',
            'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&auto=format&fit=crop&q=80',
            'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&auto=format&fit=crop&q=80',
          ],
        ),
      ],
    ),
    CustomerOrderRecord(
      number: 'MX-2026-8812',
      title: 'Traditional Clay Jebena Ceremony Set',
      status: 'DELIVERED',
      paymentStatus: 'PAID • COMPLETED',
      escrowStatus: 'RELEASED',
      paymentMethod: 'Chapa (Cards / Awash)',
      deliveryAddress: 'Piassa City Center, Addis Ababa',
      deliverySpeed: 'Standard Addis Courier',
      timeWindow: 'Afternoon (2:00 PM - 5:00 PM)',
      landmark: 'Opposite St. George Cathedral',
      recipientName: 'Dawit Kebede',
      recipientPhone: '+251 911 234 567',
      orderDate: 'Dec 08, 2026 • 04:40 PM',
      createdAt: DateTime(2026, 12, 8, 16, 40),
      otp: 'Completed',
      subtotal: 4320,
      deliveryFee: 180,
      discount: 0,
      totalAmount: 4500,
      statusColor: AppColors.brandRetail,
      items: const [
        CustomerOrderItem(
          name: 'Traditional Clay Jebena Ceremony Set',
          qty: 1,
          unitPrice: 4320,
          shopName: 'Piassa Heritage Crafts',
          marketZone: 'Piassa City Center',
          imageUrl:
              'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&auto=format&fit=crop&q=80',
          galleryImages: [
            'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&auto=format&fit=crop&q=80',
            'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=600&auto=format&fit=crop&q=80',
          ],
        ),
      ],
    ),
  ];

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

  void _showToast(
    String message, {
    Color iconColor = AppColors.brandRetailLight,
  }) {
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
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Delivery Zone',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Choose your Addis Ababa delivery hub for accurate shipping times.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.inkMuted(ctx),
                  ),
                ),
                const SizedBox(height: 14),
                ..._addisZones.map((zone) {
                  final selected = zone == _selectedZone;
                  final accent = AppColors.accentText(ctx);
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
                      color: selected ? accent : AppColors.inkMuted(ctx),
                    ),
                    title: Text(
                      zone,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? AppColors.inkPrimary(ctx)
                            : AppColors.inkSecondary(ctx),
                      ),
                    ),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: accent,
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

  void _showFavoritesSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final favProducts = CustomerDemoCatalog.products
                .where((p) => _favoriteIds.contains(p.id))
                .toList();

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Saved Favorites',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(ctx),
                          ),
                        ),
                        Text(
                          '${favProducts.length} saved',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accentText(ctx),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (favProducts.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            'Tap the heart icon on any product to save it here.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.inkMuted(ctx),
                            ),
                          ),
                        ),
                      )
                    else
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 340),
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: favProducts.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, idx) {
                            final item = favProducts[idx];
                            return Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.adaptiveGlass(ctx),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: AppColors.adaptiveBorder(ctx),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(11),
                                      color: item.artworkGradient.first
                                          .withValues(alpha: 0.22),
                                    ),
                                    child: ProductPhotoView(
                                      imageUrl: item.imageUrl,
                                      placeholderColors: item.artworkGradient,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.inkPrimary(ctx),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'ETB ${item.price.round()} • ${item.shopName}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: AppColors.accentText(ctx),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.add_shopping_cart_rounded,
                                      size: 18,
                                      color: AppColors.brandRetail,
                                    ),
                                    onPressed: () {
                                      _addToCart(item);
                                      Navigator.of(ctx).pop();
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                      size: 18,
                                      color: AppColors.error,
                                    ),
                                    onPressed: () {
                                      _toggleFavorite(item.id);
                                      setModalState(() {});
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showNotificationsSheet() {
    setState(() => _unreadNotifications = 0);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        const items = [
          (
            icon: Icons.local_shipping_outlined,
            title: 'Order MX-2026-9041 is Out for Delivery',
            body: 'Your courier is approaching Bole, Addis Ababa. OTP: 4829.',
            time: '12m ago',
            color: AppColors.brandSecondary,
          ),
          (
            icon: Icons.bolt_rounded,
            title: 'Flash Deals: Up to 25% Off Electronics',
            body: 'Verified Bole storefronts just dropped new 5G & laptop deals.',
            time: '1h ago',
            color: AppColors.brandWholesale,
          ),
          (
            icon: Icons.verified_user_outlined,
            title: 'Escrow Protection Active',
            body: 'All Telebirr & Chapa orders include 100% buyer protection.',
            time: 'Today',
            color: AppColors.brandRetail,
          ),
        ];

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 14),
                ...items.map((n) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.adaptiveGlass(ctx),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.adaptiveBorder(ctx)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: n.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(n.icon, size: 18, color: n.color),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      n.title,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.inkPrimary(ctx),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    n.time,
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      color: AppColors.inkSubtle(ctx),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                n.body,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.inkMuted(ctx),
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
    final related = CustomerDemoCatalog.products
        .where((p) => p.category == product.category && p.id != product.id)
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(
          product: product,
          relatedProducts: related,
          initialIsFavorite: _favoriteIds.contains(product.id),
          initialCartQuantity: _cartQuantities[product.id] ?? 0,
          onFavoriteChanged: (fav) {
            setState(() {
              if (fav) {
                _favoriteIds.add(product.id);
              } else {
                _favoriteIds.remove(product.id);
              }
            });
          },
          onAddToCart: (prod, qty) {
            setState(() {
              _cartQuantities[prod.id] = (_cartQuantities[prod.id] ?? 0) + qty;
            });
            _showToast('Added $qty × "${prod.name}" to cart');
          },
        ),
      ),
    );
  }

  void _showLoyaltyCardSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MercatoX Virtual Loyalty Card',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF312E81),
                        Color(0xFF1E1B4B),
                        Color(0xFF0E7490),
                      ],
                    ),
                    border: Border.all(
                      color: AppColors.brandSecondaryLight.withValues(
                        alpha: 0.45,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'MERCATOX GOLD',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              color: AppColors.brandSecondarySoft,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.contactless_rounded,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'ETB 450 Cashback',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '1,250 Loyalty Points • ${widget.customerEmail}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Earn up to 3% instant cashback on Telebirr & Chapa orders and redeem directly at checkout.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.inkMuted(ctx),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showEscrowSupportSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '24/7 Escrow Protection & Help',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceBg(ctx),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.adaptiveBorderSubtle(ctx),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '1. Pay Safely via Telebirr, Chapa or CBE Birr',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.inkPrimary(ctx),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '2. Inspect your item upon Addis Ababa courier arrival before releasing your 4-digit SMS OTP.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted(ctx),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '3. Instant full refund protection if an item does not match the listing.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.isDark(ctx)
                              ? AppColors.brandRetailLight
                              : AppColors.brandRetailHover,
                          height: 1.4,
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
    );
  }

  void _showLanguageSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        const languages = ['English', 'አማርኛ (Amharic)', 'Afaan Oromo'];
        final accent = AppColors.accentText(ctx);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Language',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 12),
                ...languages.map((lang) {
                  final selected = lang == _selectedLanguage;
                  return ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    tileColor: selected
                        ? AppColors.brandSecondary.withValues(alpha: 0.12)
                        : null,
                    leading: Icon(
                      Icons.translate_rounded,
                      size: 18,
                      color: selected ? accent : AppColors.inkMuted(ctx),
                    ),
                    title: Text(
                      lang,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: AppColors.inkPrimary(ctx),
                      ),
                    ),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: accent,
                          )
                        : null,
                    onTap: () {
                      setState(() => _selectedLanguage = lang);
                      Navigator.of(ctx).pop();
                      _showToast('Language set to $lang');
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

  void _showAppSettingsSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Settings',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.inkPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Manage notification alerts, OTP security & preferences.',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.inkMuted(context),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Material(
                      color: AppColors.surfaceBg(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: AppColors.adaptiveBorderSubtle(context),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: SwitchListTile(
                        value: _pushNotificationsEnabled,
                        activeThumbColor: AppColors.accentText(context),
                        title: Text(
                          'Push Notifications',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                        subtitle: Text(
                          'Order updates, flash deals & price drops',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                        onChanged: (val) {
                          setState(() => _pushNotificationsEnabled = val);
                          setModalState(() {});
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Material(
                      color: AppColors.surfaceBg(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: AppColors.adaptiveBorderSubtle(context),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: SwitchListTile(
                        value: _smsOtpAlertsEnabled,
                        activeThumbColor: AppColors.brandRetail,
                        title: Text(
                          'SMS Escrow OTP Alerts',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                        subtitle: Text(
                          'Send 4-digit delivery verification code via SMS',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                        onChanged: (val) {
                          setState(() => _smsOtpAlertsEnabled = val);
                          setModalState(() {});
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showPaymentMethodsSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        final accent = AppColors.accentText(ctx);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Default Payment Method',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select your preferred Ethiopian payment gateway for Escrow checkout.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.inkMuted(ctx),
                  ),
                ),
                const SizedBox(height: 12),
                ..._paymentMethods.map((pm) {
                  final active = pm.id == _selectedPaymentMethod;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Material(
                      color: active
                          ? AppColors.brandPrimary.withValues(alpha: 0.14)
                          : AppColors.surfaceBg(ctx),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                        side: BorderSide(
                          color: active
                              ? accent
                              : AppColors.adaptiveBorderSubtle(ctx),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          pm.icon,
                          size: 19,
                          color: active ? accent : AppColors.inkMuted(ctx),
                        ),
                        title: Text(
                          pm.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkPrimary(ctx),
                          ),
                        ),
                        trailing: active
                            ? Icon(
                                Icons.check_circle_rounded,
                                size: 18,
                                color: accent,
                              )
                            : null,
                        onTap: () {
                          setState(() => _selectedPaymentMethod = pm.id);
                          Navigator.of(ctx).pop();
                          _showToast('Default payment set to ${pm.label}');
                        },
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAboutAppSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About MercatoX',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceBg(ctx),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.adaptiveBorderSubtle(ctx),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MercatoX Ethiopia Mobile • v1.0.0',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accentText(ctx),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Built for trusted retail and wholesale commerce across Addis Ababa and Ethiopia with Telebirr, Chapa, CBE Birr, and SMS OTP Escrow protection.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted(ctx),
                          height: 1.4,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.scaffoldBg(context),
      drawer: ValueListenableBuilder<ThemeMode>(
        valueListenable: appThemeModeNotifier,
        builder: (context, themeMode, _) {
          return CustomerSidebarDrawer(
            customerEmail: widget.customerEmail,
            selectedZone: _selectedZone,
            selectedLanguage: _selectedLanguage,
            selectedPaymentMethod: _selectedPaymentMethod,
            selectedThemeMode: themeMode,
            wishlistCount: _favoriteIds.length,
            unreadNotifications: _unreadNotifications,
            activeOrdersCount: _orders.length,
            onOpenOrders: () => setState(() => _currentTabIndex = 3),
            onOpenFavorites: _showFavoritesSheet,
            onOpenNotifications: _showNotificationsSheet,
            onSelectCategory: (catId) {
              setState(() {
                _selectedCategory = catId;
                _currentTabIndex = 0;
              });
            },
            onSelectThemeMode: (mode) {
              appThemeModeNotifier.value = mode;
              final label = switch (mode) {
                ThemeMode.dark => 'Dark',
                ThemeMode.light => 'Light',
                ThemeMode.system => 'System',
              };
              _showToast('Theme changed to $label mode');
            },
            onOpenSettings: _showAppSettingsSheet,
            onOpenPaymentMethods: _showPaymentMethodsSheet,
            onOpenLoyaltyCard: _showLoyaltyCardSheet,
            onOpenZonePicker: _showZoneSelectorSheet,
            onOpenEscrowSupport: _showEscrowSupportSheet,
            onOpenLanguagePicker: _showLanguageSheet,
            onOpenAbout: _showAboutAppSheet,
            onSignOut: () =>
                Navigator.of(context).pushReplacementNamed(RouteNames.login),
          );
        },
      ),
      body: Stack(
        children: [
          // Top Indigo/Cyan ambient radial glow matching AuthShell
          Positioned(
            top: -110,
            left: -40,
            right: -40,
            height: 320,
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.35),
                    radius: 0.95,
                    colors: [
                      AppColors.brandPrimaryLight.withValues(alpha: 0.18),
                      AppColors.brandSecondary.withValues(alpha: 0.09),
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
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
    );
  }

  List<
    ({
      ({String id, String label, IconData icon, Color color}) category,
      List<MobileProductItem> items,
    })
  >
  _groupProductsByCategory(List<MobileProductItem> products) {
    final result =
        <
          ({
            ({String id, String label, IconData icon, Color color}) category,
            List<MobileProductItem> items,
          })
        >[];

    for (final cat in CustomerDemoCatalog.categories) {
      if (cat.id == 'ALL') continue;
      final matches = products.where((p) => p.category == cat.id).toList();
      if (matches.isNotEmpty) {
        result.add((category: cat, items: matches));
      }
    }
    return result;
  }

  // =========================================================================
  // TAB 0: MODERN MOBILE HOME FEED
  // =========================================================================
  Widget _buildHomeFeedTab() {
    final products = _filteredProducts;
    final groupedCategories = _groupProductsByCategory(products);
    final flashDeals = CustomerDemoCatalog.products
        .where((p) => p.discountPercent != null)
        .take(5)
        .toList();

    return CustomScrollView(
      slivers: [
        // Top Brand & Location Bar
        SliverToBoxAdapter(
          child: CustomerHomeAppBar(
            customerEmail: widget.customerEmail,
            selectedZone: _selectedZone,
            wishlistCount: _favoriteIds.length,
            onZoneTap: _showZoneSelectorSheet,
            onWishlistTap: _showFavoritesSheet,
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

        // Glowing Story Highlights Row
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: CustomerStoriesStrip(
              stories: CustomerDemoCatalog.quickStories,
              activeCategory: _selectedCategory,
              onStoryTap: (catFilter) =>
                  setState(() => _selectedCategory = catFilter),
            ),
          ),
        ),

        // Swipeable Hero Carousel
        SliverToBoxAdapter(
          child: CustomerHeroBanner(
            onShopNow: () => setState(() => _currentTabIndex = 1),
            onCardPromoTap: _showLoyaltyCardSheet,
          ),
        ),

        // Shop by Department Horizontal Strip
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 4),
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
                                ? cat.color.withValues(alpha: 0.18)
                                : AppColors.surfaceBg(context),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? cat.color.withValues(alpha: 0.80)
                                  : AppColors.adaptiveBorderSubtle(context),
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
                                    : AppColors.inkMuted(context),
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
                    badgeText: 'ENDS 02:41:18',
                    actionLabel: 'Explore',
                    onAction: () => setState(() => _currentTabIndex = 1),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 256,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: flashDeals.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, idx) {
                        final item = flashDeals[idx];
                        return SizedBox(
                          width: 170,
                          child: ProductCard(
                            product: item,
                            isFavorite: _favoriteIds.contains(item.id),
                            cartQuantity: _cartQuantities[item.id] ?? 0,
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

        // Verified Ethiopian Merchants Row
        if (_selectedCategory == 'ALL' && _searchQuery.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(
                    title: 'Verified Ethiopian Stores',
                    actionLabel: 'All Stores',
                    onAction: () => setState(() => _currentTabIndex = 1),
                  ),
                  const SizedBox(height: 10),
                  CustomerFeaturedStoresRow(
                    stores: CustomerDemoCatalog.featuredStores,
                    onStoreTap: (store) {
                      setState(() => _selectedCategory = store.categoryFilter);
                      _showToast(
                        'Showing products from ${store.name}',
                        iconColor: AppColors.brandSecondaryLight,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

        // Curated Marketplace by Category Header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 18, 0, 12),
            child: _SectionHeader(
              title: _selectedCategory == 'ALL'
                  ? 'Shop by Category'
                  : '$_selectedCategory Collection',
              actionLabel: '${products.length} items',
              onAction: () => setState(() => _currentTabIndex = 1),
            ),
          ),
        ),

        // Category-Grouped Horizontal Scroll Columns
        if (groupedCategories.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
              child: Center(
                child: Text(
                  'No products match your search or category filter.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.inkMuted(context),
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, idx) {
                final group = groupedCategories[idx];
                return _CategoryProductColumnSection(
                  category: group.category,
                  products: group.items,
                  favoriteIds: _favoriteIds,
                  cartQuantities: _cartQuantities,
                  onFavoriteToggle: _toggleFavorite,
                  onAddToCart: _addToCart,
                  onProductTap: _showProductDetailSheet,
                  onSeeAllTap: () {
                    setState(() {
                      _selectedCategory = group.category.id;
                      _currentTabIndex = 1;
                    });
                  },
                );
              }, childCount: groupedCategories.length),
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
              Expanded(
                child: Text(
                  'Explore Marketplace',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(context),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.brandPrimary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: AppColors.brandPrimaryLight.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  '${products.length} Items',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentText(context),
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
                        ? cat.color.withValues(alpha: 0.18)
                        : AppColors.surfaceBg(context),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: selected
                          ? cat.color
                          : AppColors.adaptiveBorderSubtle(context),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      cat.label,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? AppColors.inkPrimary(context)
                            : AppColors.inkMuted(context),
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
              mainAxisExtent: 256,
            ),
            itemCount: products.length,
            itemBuilder: (context, idx) {
              final item = products[idx];
              return ProductCard(
                product: item,
                isFavorite: _favoriteIds.contains(item.id),
                cartQuantity: _cartQuantities[item.id] ?? 0,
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
  void _handleCheckout(
    List<({MobileProductItem product, int qty})> cartEntries,
    double total,
    double savings,
  ) {
    if (cartEntries.isEmpty) return;

    final subtotal = cartEntries.fold<double>(
      0,
      (sum, entry) => sum + entry.product.price * entry.qty,
    );
    double promoDiscount = 0;
    if (_appliedPromoCode == 'ADDIS200' && subtotal >= 1000) {
      promoDiscount = 200;
    } else if (_appliedPromoCode == 'BUNA10') {
      promoDiscount = (subtotal * 0.10).roundToDouble();
    }
    final initialDeliveryFee = subtotal >= 5000.0 ? 0.0 : 180.0;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CustomerCheckoutScreen(
          cartEntries: cartEntries,
          customerEmail: widget.customerEmail,
          initialZone: _selectedZone,
          deliveryZones: _addisZones,
          initialPaymentMethod: _selectedPaymentMethod,
          appliedPromoCode: _appliedPromoCode,
          initialSubtotal: subtotal,
          promoDiscount: promoDiscount,
          initialDeliveryFee: initialDeliveryFee,
          onConfirmOrder: (result) {
            final firstTitle = cartEntries.first.product.name;
            final extraCount = cartEntries.length - 1;
            final orderTitle = extraCount > 0
                ? '$firstTitle + $extraCount more item(s)'
                : firstTitle;
            final orderNum = 'MX-2026-${9100 + _orders.length}';
            final otpCode =
                '${4100 + ((result.finalTotal.round() + _orders.length * 73) % 5800)}';

            final now = DateTime.now();
            final orderItems = cartEntries
                .map(
                  (e) => CustomerOrderItem(
                    name: e.product.name,
                    qty: e.qty,
                    unitPrice: e.product.price,
                    shopName: e.product.shopName,
                    marketZone: e.product.marketZone,
                    imageUrl: e.product.imageUrl,
                    galleryImages: e.product.allImages,
                  ),
                )
                .toList();
            final computedDeliveryFee =
                (result.finalTotal - subtotal + promoDiscount)
                    .clamp(0.0, double.infinity);

            final newOrder = CustomerOrderRecord(
              number: orderNum,
              title:
                  '$orderTitle • ${result.recipientName} (${result.streetWoreda})',
              status: 'ESCROW LOCKED',
              paymentStatus: 'PAID • ${result.paymentMethod}',
              escrowStatus: 'PAID • ${result.paymentMethod}',
              paymentMethod: result.paymentMethod,
              deliveryAddress:
                  '${result.streetWoreda}, ${result.subCityZone}, ${result.city}',
              deliverySpeed: result.deliverySpeed,
              timeWindow: result.timeWindow,
              landmark: result.landmarkHouse,
              recipientName: result.recipientName,
              recipientPhone: result.phoneNumber,
              orderDate: '',
              createdAt: now,
              otp: 'OTP: $otpCode',
              subtotal: subtotal,
              deliveryFee: computedDeliveryFee,
              discount: promoDiscount,
              totalAmount: result.finalTotal,
              statusColor: AppColors.brandRetail,
              items: orderItems,
            );

            setState(() {
              _selectedZone = result.subCityZone;
              _selectedPaymentMethod = result.paymentMethod;
              _orders.insert(
                0,
                CustomerOrderRecord(
                  number: newOrder.number,
                  title: newOrder.title,
                  status: newOrder.status,
                  paymentStatus: newOrder.paymentStatus,
                  escrowStatus: newOrder.escrowStatus,
                  paymentMethod: newOrder.paymentMethod,
                  deliveryAddress: newOrder.deliveryAddress,
                  deliverySpeed: newOrder.deliverySpeed,
                  timeWindow: newOrder.timeWindow,
                  landmark: newOrder.landmark,
                  recipientName: newOrder.recipientName,
                  recipientPhone: newOrder.recipientPhone,
                  orderDate:
                      '${newOrder.formattedDateOnly} • ${newOrder.formattedTimeOnly}',
                  createdAt: now,
                  otp: newOrder.otp,
                  subtotal: newOrder.subtotal,
                  deliveryFee: newOrder.deliveryFee,
                  discount: newOrder.discount,
                  totalAmount: newOrder.totalAmount,
                  statusColor: newOrder.statusColor,
                  items: newOrder.items,
                ),
              );
              _cartQuantities.clear();
              _appliedPromoCode = null;
              _currentTabIndex = 3;
            });

            _showToast(
              'Order $orderNum confirmed to ${result.subCityZone}, ${result.city}!',
              iconColor: AppColors.brandRetailLight,
            );
          },
        ),
      ),
    );
  }

  Widget _buildCartTab() {
    final cartEntries = <({MobileProductItem product, int qty})>[];
    for (final entry in _cartQuantities.entries) {
      if (entry.value <= 0) continue;
      final match = CustomerDemoCatalog.products
          .where((p) => p.id == entry.key)
          .firstOrNull;
      if (match != null) {
        cartEntries.add((product: match, qty: entry.value));
      }
    }

    final inCartIds = cartEntries.map((e) => e.product.id).toSet();
    final recommended = CustomerDemoCatalog.products
        .where((p) => !inCartIds.contains(p.id))
        .take(5)
        .toList();

    return CustomerCartView(
      cartEntries: cartEntries,
      recommendedProducts: recommended,
      totalCartCount: _totalCartCount,
      selectedZone: _selectedZone,
      selectedPaymentMethod: _selectedPaymentMethod,
      appliedPromoCode: _appliedPromoCode,
      paymentMethods: _paymentMethods,
      onZoneTap: _showZoneSelectorSheet,
      onBrowseTap: () => setState(() => _currentTabIndex = 0),
      onClearCart: () {
        setState(() {
          _cartQuantities.clear();
          _appliedPromoCode = null;
        });
        _showToast('Shopping cart cleared', iconColor: AppColors.textMuted);
      },
      onProductTap: _showProductDetailSheet,
      onIncrementQty: (id) {
        setState(() => _cartQuantities[id] = (_cartQuantities[id] ?? 0) + 1);
      },
      onDecrementQty: (id) {
        setState(() {
          final next = (_cartQuantities[id] ?? 0) - 1;
          if (next <= 0) {
            _cartQuantities.remove(id);
          } else {
            _cartQuantities[id] = next;
          }
        });
      },
      onRemoveItem: (id) {
        setState(() => _cartQuantities.remove(id));
        _showToast('Removed item from cart', iconColor: AppColors.textMuted);
      },
      onAddRecommended: _addToCart,
      onSelectPaymentMethod: (pm) =>
          setState(() => _selectedPaymentMethod = pm),
      onSelectPromoCode: (code) {
        setState(() => _appliedPromoCode = code);
        _showToast(
          code == null ? 'Voucher removed' : 'Promo $code applied to cart!',
          iconColor: code == null
              ? AppColors.textMuted
              : AppColors.brandWholesaleLight,
        );
      },
      onCheckout: (total, savings) =>
          _handleCheckout(cartEntries, total, savings),
    );
  }

  // =========================================================================
  // TAB 3: CUSTOMER ORDERS & ESCROW TRACKING
  // =========================================================================
  void _openOrderReceipt(CustomerOrderRecord order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CustomerOrderReceiptScreen(
          order: order,
          customerEmail: widget.customerEmail,
        ),
      ),
    );
  }

  void _openOrderDetail(CustomerOrderRecord order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CustomerOrderDetailScreen(
          order: order,
          customerEmail: widget.customerEmail,
          onViewReceipt: () => _openOrderReceipt(order),
          onDownloadPdf: () => _downloadOrderPdf(order),
        ),
      ),
    );
  }

  Future<void> _confirmDeleteOrder(CustomerOrderRecord order) async {
    final isDark = AppColors.isDark(context);
    final dangerColor = isDark ? AppColors.errorLight : AppColors.error;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.cardBg(ctx),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.adaptiveBorder(ctx)),
          ),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          contentPadding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          title: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: dangerColor,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  'Delete Order?',
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(ctx),
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to delete order ${order.number}? This action cannot be undone.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.inkMuted(ctx),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.adaptiveGlass(ctx),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.adaptiveBorderSubtle(ctx),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkPrimary(ctx),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${formatEtb(order.totalAmount)} • ${order.status}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentText(ctx),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      side: BorderSide(color: AppColors.adaptiveBorder(ctx)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      foregroundColor: AppColors.inkPrimary(ctx),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      backgroundColor: AppColors.error,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    child: const Text(
                      'Delete Order',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;
    setState(() {
      _orders.removeWhere((o) => o.number == order.number);
    });
    _showToast(
      'Deleted order ${order.number}',
      iconColor: AppColors.errorLight,
    );
  }

  Future<void> _downloadOrderPdf(CustomerOrderRecord order) async {
    final result = await OrderReceiptPdfService.downloadReceiptPdf(
      order,
      customerEmail: widget.customerEmail,
    );
    if (!mounted) return;
    final kb = (result.bytes.length / 1024).toStringAsFixed(1);
    _showToast('Downloaded ${result.fileName} ($kb KB)');
  }

  Widget _buildOrdersTab() {
    return CustomerOrdersView(
      orders: _orders,
      onViewReceipt: _openOrderReceipt,
      onDownloadPdf: _downloadOrderPdf,
      onViewDetail: _openOrderDetail,
      onDeleteOrder: _confirmDeleteOrder,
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
            color: AppColors.surfaceBg(context),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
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
                    Text(
                      'Verified Customer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.inkPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.customerEmail,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.accentText(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _selectedZone,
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
        ),
        const SizedBox(height: 16),

        _ProfileOptionTile(
          icon: Icons.inventory_2_outlined,
          title: 'My Orders & Escrow OTP',
          subtitle: '${_orders.length} active or past order(s)',
          onTap: () => setState(() => _currentTabIndex = 3),
        ),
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
          onTap: _showFavoritesSheet,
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
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(
            Icons.search_rounded,
            size: 19,
            color: AppColors.accentText(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.inkPrimary(context),
              ),
              decoration: InputDecoration(
                hintText: 'Search coffee, electronics, Habesha Kemis...',
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: AppColors.inkSubtle(context),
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
              icon: Icon(
                Icons.close_rounded,
                size: 16,
                color: AppColors.inkMuted(context),
              ),
              onPressed: onClear,
            )
          else
            IconButton(
              icon: Icon(
                Icons.tune_rounded,
                size: 18,
                color: AppColors.inkMuted(context),
              ),
              onPressed: onFilterTap,
            ),
        ],
      ),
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
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkPrimary(context),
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
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accentText(context),
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: AppColors.accentText(context),
                ),
              ],
            ),
          ),
        ],
      ),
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
        color: AppColors.surfaceBg(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.adaptiveGlass(context),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.accentText(context)),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.inkPrimary(context),
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: AppColors.inkMuted(context)),
          ),
          trailing: Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.inkMuted(context),
          ),
        ),
      ),
    );
  }
}

/// Clean editorial Category Column grouping same-category products in a horizontal scroll strip.
class _CategoryProductColumnSection extends StatelessWidget {
  final ({String id, String label, IconData icon, Color color}) category;
  final List<MobileProductItem> products;
  final Set<String> favoriteIds;
  final Map<String, int> cartQuantities;
  final ValueChanged<String> onFavoriteToggle;
  final ValueChanged<MobileProductItem> onAddToCart;
  final ValueChanged<MobileProductItem> onProductTap;
  final VoidCallback onSeeAllTap;

  const _CategoryProductColumnSection({
    required this.category,
    required this.products,
    required this.favoriteIds,
    required this.cartQuantities,
    required this.onFavoriteToggle,
    required this.onAddToCart,
    required this.onProductTap,
    required this.onSeeAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(category.icon, size: 16, color: category.color),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.inkPrimary(context),
                          letterSpacing: -0.2,
                        ),
                      ),
                      Text(
                        '${products.length} curated picks • Swipe horizontally',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.inkMuted(context),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onSeeAllTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'See All',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: category.color,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 16,
                        color: category.color,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          SizedBox(
            height: 256,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: products.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final item = products[idx];
                return SizedBox(
                  width: 170,
                  child: ProductCard(
                    product: item,
                    isFavorite: favoriteIds.contains(item.id),
                    cartQuantity: cartQuantities[item.id] ?? 0,
                    onFavoriteToggle: () => onFavoriteToggle(item.id),
                    onAddToCart: () => onAddToCart(item),
                    onTap: () => onProductTap(item),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
