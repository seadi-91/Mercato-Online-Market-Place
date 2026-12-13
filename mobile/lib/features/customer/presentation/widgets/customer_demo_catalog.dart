import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Curated sample catalog, stories, and verified stores powered strictly by HTTP image URLs.
class CustomerDemoCatalog {
  CustomerDemoCatalog._();

  static const List<
    ({
      String id,
      String title,
      String categoryFilter,
      String imageUrl,
      List<Color> colors,
      String badge,
    })
  >
  quickStories = [
    (
      id: 'flash',
      title: 'Flash Deals',
      categoryFilter: 'ALL',
      imageUrl:
          'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=400&auto=format&fit=crop&q=80',
      colors: [Color(0xFFF43F5E), AppColors.brandWholesale],
      badge: 'HOT',
    ),
    (
      id: 'coffee',
      title: 'Kaffa Coffee',
      categoryFilter: 'Agriculture',
      imageUrl:
          'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=400&auto=format&fit=crop&q=80',
      colors: [AppColors.brandRetail, AppColors.brandSecondary],
      badge: 'NEW',
    ),
    (
      id: 'tech',
      title: 'Bole Tech',
      categoryFilter: 'Electronics',
      imageUrl:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400&auto=format&fit=crop&q=80',
      colors: [AppColors.brandPrimary, AppColors.brandSecondaryLight],
      badge: '-25%',
    ),
    (
      id: 'habesha',
      title: 'Fashion Hub',
      categoryFilter: 'Fashion',
      imageUrl:
          'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&auto=format&fit=crop&q=80',
      colors: [AppColors.brandWholesale, Color(0xFFEA580C)],
      badge: 'TOP',
    ),
    (
      id: 'kitchen',
      title: 'Jebena & Home',
      categoryFilter: 'Home & Kitchen',
      imageUrl:
          'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400&auto=format&fit=crop&q=80',
      colors: [AppColors.brandAccent, AppColors.brandPrimaryLight],
      badge: 'ETH',
    ),
    (
      id: 'beauty',
      title: 'Glow Care',
      categoryFilter: 'Cosmetics',
      imageUrl:
          'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=400&auto=format&fit=crop&q=80',
      colors: [Color(0xFFEC4899), AppColors.brandPrimary],
      badge: 'PURE',
    ),
  ];

  static const List<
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
  featuredStores = [
    (
      name: 'Kaffa Highland Roasters',
      zone: 'Mercato Hub',
      rating: 4.9,
      specialty: 'Specialty Coffee & Teff',
      accent: AppColors.brandRetail,
      imageUrl:
          'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=400&auto=format&fit=crop&q=80',
      categoryFilter: 'Agriculture',
    ),
    (
      name: 'Addis Smart Hub',
      zone: 'Bole Medhanialem',
      rating: 4.9,
      specialty: '5G Phones & Laptops',
      accent: AppColors.brandSecondary,
      imageUrl:
          'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400&auto=format&fit=crop&q=80',
      categoryFilter: 'Electronics',
    ),
    (
      name: 'Shiro Meda Tailors',
      zone: 'Shiro Meda',
      rating: 5.0,
      specialty: 'Apparel & Leather Goods',
      accent: AppColors.brandWholesale,
      imageUrl:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&auto=format&fit=crop&q=80',
      categoryFilter: 'Fashion',
    ),
    (
      name: 'Piassa Heritage Crafts',
      zone: 'Piassa',
      rating: 4.9,
      specialty: 'Clay Jebena & Kitchen',
      accent: AppColors.brandAccent,
      imageUrl:
          'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400&auto=format&fit=crop&q=80',
      categoryFilter: 'Home & Kitchen',
    ),
  ];

  static const List<({String id, String label, IconData icon, Color color})>
  categories = [
    (
      id: 'ALL',
      label: 'All',
      icon: Icons.apps_rounded,
      color: AppColors.brandPrimaryLight,
    ),
    (
      id: 'Electronics',
      label: 'Electronics',
      icon: Icons.laptop_mac_rounded,
      color: AppColors.brandSecondary,
    ),
    (
      id: 'Agriculture',
      label: 'Coffee & Spices',
      icon: Icons.grass_rounded,
      color: AppColors.brandRetail,
    ),
    (
      id: 'Fashion',
      label: 'Fashion & Shoes',
      icon: Icons.checkroom_rounded,
      color: AppColors.brandWholesale,
    ),
    (
      id: 'Home & Kitchen',
      label: 'Home & Kitchen',
      icon: Icons.coffee_maker_outlined,
      color: AppColors.brandAccent,
    ),
    (
      id: 'Cosmetics',
      label: 'Cosmetics & Glow',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFFEC4899),
    ),
    (
      id: 'Kids',
      label: 'Kids & Baby',
      icon: Icons.child_care_rounded,
      color: Color(0xFFA855F7),
    ),
  ];

  static const List<MobileProductItem> products = [
    // ================= ELECTRONICS =================
    MobileProductItem(
      id: 'prod-elec-1',
      name: 'Flagship Pro 5G Smartphone (256GB / 12GB RAM)',
      category: 'Electronics',
      price: 54900,
      originalPrice: 61000,
      rating: 4.9,
      reviewCount: 112,
      shopName: 'Addis Smart Hub',
      marketZone: 'Bole Medhanialem',
      badge: 'Hot Deal',
      imageUrl:
          'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Factory-unlocked 5G flagship featuring a 120Hz AMOLED display, pro-grade triple camera array with OIS, 256GB UFS 4.0 storage, and 12GB LPDDR5X RAM. Sealed box with full IMEI verification.',
      stockCount: 9,
      warranty: '12-Month Official Addis Warranty',
      deliveryEstimate: '2-4 Hours Express in Addis',
      specifications: [
        (label: 'Storage & RAM', value: '256GB / 12GB RAM'),
        (label: 'Display', value: '6.7" 120Hz AMOLED'),
        (label: 'Network', value: 'Dual SIM 5G Unlocked'),
        (label: 'Condition', value: 'Brand New Factory Sealed'),
      ],
      artworkGradient: [AppColors.brandPrimary, AppColors.brandSecondary],
    ),
    MobileProductItem(
      id: 'prod-elec-2',
      name: 'Wireless Active Noise Cancelling Headphones',
      category: 'Electronics',
      price: 9400,
      originalPrice: 11500,
      rating: 4.8,
      reviewCount: 64,
      shopName: 'Megenagna Audio Lab',
      marketZone: 'Megenagna',
      badge: 'Best Sound',
      imageUrl:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Studio-tuned over-ear Bluetooth 5.3 headphones with hybrid active noise cancellation (-42dB), plush memory-foam ear cushions, USB-C fast charging, and up to 45 hours playback.',
      stockCount: 14,
      warranty: '6-Month Replacement Warranty',
      deliveryEstimate: 'Same-day Addis Ababa Delivery',
      specifications: [
        (label: 'Noise Control', value: 'Hybrid ANC (-42dB)'),
        (label: 'Battery Life', value: '45 Hours + Fast Charge'),
        (label: 'Connectivity', value: 'Bluetooth 5.3 & 3.5mm'),
        (label: 'In The Box', value: 'Hard Case & USB-C Cable'),
      ],
      artworkGradient: [AppColors.brandSecondary, AppColors.brandPrimaryHover],
    ),
    MobileProductItem(
      id: 'prod-elec-3',
      name: 'UltraBook Pro 14" Creator Laptop (16GB / 512GB)',
      category: 'Electronics',
      price: 89500,
      originalPrice: 98000,
      rating: 4.9,
      reviewCount: 38,
      shopName: 'Bole Tech Plaza',
      marketZone: 'Bole',
      badge: 'Warranty',
      imageUrl:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Slim aluminum creator ultrabook built for software engineers, designers, and video editors. Backlit keyboard, Wi-Fi 6E, Thunderbolt ports, and calibrated 14-inch Retina-class display.',
      stockCount: 5,
      warranty: '12-Month Hardware Warranty',
      deliveryEstimate: 'Same-day Courier with Inspection',
      specifications: [
        (label: 'Memory / SSD', value: '16GB RAM / 512GB NVMe'),
        (label: 'Display', value: '14.2" 2.8K Anti-Glare'),
        (label: 'Battery', value: 'Up to 14 Hours'),
        (label: 'Chassis', value: 'CNC Unibody Aluminum'),
      ],
      artworkGradient: [AppColors.brandPrimaryLight, AppColors.brandSecondary],
    ),

    // ================= COFFEE & SPICES (AGRICULTURE) =================
    MobileProductItem(
      id: 'prod-agri-1',
      name: 'Yirgacheffe Specialty Washed Coffee Beans (2kg)',
      category: 'Agriculture',
      price: 2450,
      originalPrice: 2950,
      rating: 4.9,
      reviewCount: 84,
      shopName: 'Kaffa Highland Roasters',
      marketZone: 'Mercato Hub',
      badge: 'Best Seller',
      imageUrl:
          'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Single-origin Grade 1 washed Arabica harvested at 2,050m in Gedeb Yirgacheffe. Floral jasmine aroma with bright bergamot, honey, and citrus finish—freshly roasted in small Addis batches.',
      stockCount: 32,
      warranty: 'Fresh Roast Date Guaranteed',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Origin', value: 'Gedeb, Yirgacheffe'),
        (label: 'Grade / Process', value: 'Grade 1 Washed Arabica'),
        (label: 'Net Weight', value: '2 Kilograms (2 × 1kg)'),
        (label: 'Roast Profile', value: 'Medium City+ Whole Bean'),
      ],
      artworkGradient: [AppColors.brandRetail, AppColors.brandSecondary],
    ),
    MobileProductItem(
      id: 'prod-agri-2',
      name: 'Artisan Ethiopian Berbere & Mitmita Spice Box',
      category: 'Agriculture',
      price: 1350,
      originalPrice: 1650,
      rating: 4.8,
      reviewCount: 47,
      shopName: 'Mercato Spice Guild',
      marketZone: 'Mercato',
      imageUrl:
          'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Sun-dried Mareko Fana chili blended with korarima (Ethiopian cardamom), fenugreek, ginger, garlic, and sacred basil. Vacuum-sealed in food-safe airtight pouches to preserve aroma.',
      stockCount: 24,
      warranty: '100% Pure Organic Spices',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Contents', value: '1kg Berbere + 500g Mitmita'),
        (label: 'Chili Origin', value: 'Mareko, SNNPR'),
        (label: 'Additives', value: 'Zero Preservatives / Dyes'),
        (label: 'Packaging', value: 'Airtight Foil Pouch'),
      ],
      artworkGradient: [AppColors.brandWholesale, Color(0xFFEA580C)],
    ),
    MobileProductItem(
      id: 'prod-agri-3',
      name: 'Pure Tigray & Bale Forest White Honey (1kg)',
      category: 'Agriculture',
      price: 1850,
      originalPrice: 2200,
      rating: 5.0,
      reviewCount: 59,
      shopName: 'Highland Apiary Coop',
      marketZone: 'Piassa',
      badge: '100% Pure',
      imageUrl:
          'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Raw, unfiltered highland white honey harvested from mountain wildflower blossoms. Rich creamy texture ideal for Tej crafting, breakfast bread, and natural immunity support.',
      stockCount: 19,
      warranty: 'Lab-Tested Raw Honey',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Net Weight', value: '1 Kilogram Glass Jar'),
        (label: 'Processing', value: 'Raw Cold-Extracted'),
        (label: 'Floral Source', value: 'Highland White Blossom'),
        (label: 'Purity', value: 'Zero Added Sugar'),
      ],
      artworkGradient: [AppColors.brandRetail, Color(0xFF0D9488)],
    ),

    // ================= FASHION & SHOES =================
    MobileProductItem(
      id: 'prod-fash-1',
      name: 'Handcrafted Ethiopian Leather Oxford Shoes',
      category: 'Fashion',
      price: 6800,
      originalPrice: 8200,
      rating: 5.0,
      reviewCount: 41,
      shopName: 'Addis Leather Works',
      marketZone: 'Shiro Meda',
      badge: 'Trending',
      imageUrl:
          'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Hand-stitched in Addis Ababa using full-grain Ethiopian highland cowhide leather with breathable calfskin lining and durable stitched rubber-leather outsole.',
      stockCount: 11,
      warranty: '7-Day Size Exchange Guarantee',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Material', value: '100% Full-Grain Leather'),
        (label: 'Sizes', value: 'EU 40 – 45 Available'),
        (label: 'Sole', value: 'Blake-Stitched Cushion'),
        (label: 'Craft', value: 'Made in Ethiopia'),
      ],
      artworkGradient: [AppColors.brandWholesale, AppColors.brandPrimary],
    ),
    MobileProductItem(
      id: 'prod-fash-2',
      name: 'Executive Full-Grain Leather Travel Backpack',
      category: 'Fashion',
      price: 5400,
      originalPrice: 6500,
      rating: 4.8,
      reviewCount: 33,
      shopName: 'Shiro Meda Tailors',
      marketZone: 'Shiro Meda',
      imageUrl:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Water-resistant Ethiopian leather everyday & travel backpack featuring a padded 16-inch laptop sleeve, brass YKK zippers, and ergonomic breathable back straps.',
      stockCount: 8,
      warranty: '1-Year Stitching Warranty',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Laptop Fit', value: 'Up to 16" Padded Sleeve'),
        (label: 'Leather', value: 'Oil-Tanned Ethiopian Hide'),
        (label: 'Capacity', value: '22 Liters'),
        (label: 'Hardware', value: 'Solid Brass Zippers'),
      ],
      artworkGradient: [AppColors.brandPrimary, AppColors.brandWholesale],
    ),
    MobileProductItem(
      id: 'prod-fash-3',
      name: 'Lightweight Cushion Street Running Sneakers',
      category: 'Fashion',
      price: 4950,
      originalPrice: 5900,
      rating: 4.7,
      reviewCount: 72,
      shopName: 'Kazanchis Footwear',
      marketZone: 'Kazanchis',
      badge: 'New Drop',
      imageUrl:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Ultra-lightweight engineered knit running shoes with responsive EVA energy-return midsole and high-traction outsole built for Addis streets and morning workouts.',
      stockCount: 21,
      warranty: 'Free Return on Unworn Pairs',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Upper', value: 'Breathable Fly-Knit Mesh'),
        (label: 'Midsole', value: 'Dual-Density Bounce EVA'),
        (label: 'Sizes', value: 'EU 38 – 45'),
        (label: 'Weight', value: '245g per shoe'),
      ],
      artworkGradient: [Color(0xFFF43F5E), AppColors.brandWholesale],
    ),

    // ================= HOME & KITCHEN =================
    MobileProductItem(
      id: 'prod-home-1',
      name: 'Philips Digital Airfryer XXL 7.2L Rapid Air',
      category: 'Home & Kitchen',
      price: 28500,
      originalPrice: 32000,
      rating: 4.8,
      reviewCount: 53,
      shopName: 'Bole Home Appliances',
      marketZone: 'Bole Medhanialem',
      badge: 'Verified',
      imageUrl:
          'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1556912172-45b7abe8b7e1?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1584269600464-37b1b58a9fe7?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Family-size 7.2L digital airfryer using Rapid Air swirl technology to fry, roast, grill, and bake with up to 90% less fat. 220V Ethiopia-compatible plug & dishwasher-safe basket.',
      stockCount: 7,
      warranty: '12-Month Appliance Warranty',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Capacity', value: '7.2 Liters (Family XXL)'),
        (label: 'Voltage', value: '220-240V / 2000W'),
        (label: 'Programs', value: '7 Digital Touch Presets'),
        (label: 'Basket', value: 'Non-Stick Dishwasher Safe'),
      ],
      artworkGradient: [AppColors.brandAccent, AppColors.brandPrimaryLight],
    ),
    MobileProductItem(
      id: 'prod-home-2',
      name: 'Traditional Clay Jebena Coffee Ceremony Set',
      category: 'Home & Kitchen',
      price: 4500,
      originalPrice: 5200,
      rating: 4.9,
      reviewCount: 67,
      shopName: 'Piassa Heritage Crafts',
      marketZone: 'Piassa',
      imageUrl:
          'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1584269600464-37b1b58a9fe7?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Complete Ethiopian Buna ceremony bundle including a cured black-clay Jebena pot, woven grass matot stand, 6 porcelain Sini cups, Rekebot tray, and brass incense burner.',
      stockCount: 15,
      warranty: 'Bubble-Wrapped Safe Delivery',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Includes', value: 'Jebena + 6 Sini + Matot'),
        (label: 'Material', value: 'Kiln-Fired Highland Clay'),
        (label: 'Capacity', value: '8-10 Cups per Brew'),
        (label: 'Origin', value: 'Kechene Potter Guild'),
      ],
      artworkGradient: [AppColors.brandWholesale, Color(0xFFEA580C)],
    ),
    MobileProductItem(
      id: 'prod-home-3',
      name: 'Barista Stainless Steel Kettle & Buna Grinder',
      category: 'Home & Kitchen',
      price: 11200,
      originalPrice: 13400,
      rating: 4.8,
      reviewCount: 28,
      shopName: 'Sarbet Kitchen Pro',
      marketZone: 'Sarbet',
      imageUrl:
          'https://images.unsplash.com/photo-1584269600464-37b1b58a9fe7?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1584269600464-37b1b58a9fe7?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Precision gooseneck electric kettle paired with a 38-step conical stainless steel burr coffee grinder for pour-over, French press, and espresso enthusiasts.',
      stockCount: 10,
      warranty: '12-Month Electrical Warranty',
      deliveryEstimate: 'Next-day Addis Delivery',
      specifications: [
        (label: 'Kettle', value: '1.0L 304 Stainless Steel'),
        (label: 'Grinder', value: '38-Step Conical Burr'),
        (label: 'Power', value: '220V / 1500W Rapid Boil'),
        (label: 'Safety', value: 'Auto Shut-Off Boil Dry'),
      ],
      artworkGradient: [AppColors.brandSecondary, AppColors.brandAccent],
    ),

    // ================= COSMETICS & GLOW =================
    MobileProductItem(
      id: 'prod-cosm-1',
      name: 'Organic Ethiopian Moringa & Shea Skincare Set',
      category: 'Cosmetics',
      price: 1950,
      originalPrice: 2400,
      rating: 4.8,
      reviewCount: 29,
      shopName: 'Abyssinia Natural Beauty',
      marketZone: 'Sarbet',
      badge: 'New',
      imageUrl:
          'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1608248597359-5f2571e2c943?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Three-step botanical skincare routine crafted with Arba Minch Moringa leaf extract, Vitamin E, and cold-pressed Gambella shea butter for deep hydration.',
      stockCount: 27,
      warranty: 'Dermatologically Tested',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Set Includes', value: 'Cleanser + Serum + Cream'),
        (label: 'Key Actives', value: 'Moringa & Shea Nilotica'),
        (label: 'Skin Type', value: 'All Skin Types / Sensitive'),
        (label: 'Formula', value: 'Paraben & Sulfate Free'),
      ],
      artworkGradient: [Color(0xFFEC4899), AppColors.brandPrimary],
    ),
    MobileProductItem(
      id: 'prod-cosm-2',
      name: 'Pure Nilotica Shea Moisture Body Butter',
      category: 'Cosmetics',
      price: 1450,
      originalPrice: 1750,
      rating: 4.9,
      reviewCount: 44,
      shopName: 'Gambella Botanicals',
      marketZone: 'Bole Atlas',
      imageUrl:
          'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1556228722-d0b5de70b774?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Whipped East African Nilotica shea butter infused with sweet almond oil and delicate vanilla-citrus essence. Melts instantly on skin without greasy residue.',
      stockCount: 34,
      warranty: '100% Cold-Pressed Pure',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Jar Volume', value: '250ml Glass Jar'),
        (label: 'Origin', value: 'Gambella Cooperatives'),
        (label: 'Texture', value: 'Whipped Fast-Absorb'),
        (label: 'Shelf Life', value: '18 Months Unopened'),
      ],
      artworkGradient: [Color(0xFFF472B6), AppColors.brandPrimaryLight],
    ),
    MobileProductItem(
      id: 'prod-cosm-3',
      name: 'Botanical Rosewater & Frankincense Serum',
      category: 'Cosmetics',
      price: 2300,
      originalPrice: 2700,
      rating: 4.9,
      reviewCount: 51,
      shopName: 'Rift Valley Apothecary',
      marketZone: 'Old Airport',
      badge: 'Organic',
      imageUrl:
          'https://images.unsplash.com/photo-1608248597359-5f2571e2c943?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1608248597359-5f2571e2c943?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Concentrated brightening facial elixir featuring Ethiopian highland Boswellia frankincense hydrosol, organic rosewater, and plant-derived hyaluronic acid.',
      stockCount: 18,
      warranty: 'Small-Batch Fresh Blend',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Dropper Size', value: '50ml UV-Amber Bottle'),
        (label: 'Key Active', value: 'Boswellia & Rosewater'),
        (label: 'Benefit', value: 'Glow & Tone Balance'),
        (label: 'Cruelty Free', value: '100% Vegan Botanical'),
      ],
      artworkGradient: [Color(0xFFEC4899), AppColors.brandSecondary],
    ),

    // ================= KIDS & BABY =================
    MobileProductItem(
      id: 'prod-kids-1',
      name: 'Organic Ethiopian Cotton Baby Gabi Wrap',
      category: 'Kids',
      price: 2600,
      originalPrice: 3100,
      rating: 5.0,
      reviewCount: 35,
      shopName: 'Ethio Heritage Baby Wear',
      marketZone: 'Shiro Meda',
      badge: 'Soft Knit',
      imageUrl:
          'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Double-layered breathable organic Ethiopian cotton baby wrap blanket finished with delicate handwoven Tibeb borders—gentle on newborn skin year-round.',
      stockCount: 22,
      warranty: 'Hypoallergenic Natural Cotton',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Fabric', value: '100% Organic Handloom Cotton'),
        (label: 'Dimensions', value: '110cm × 120cm'),
        (label: 'Age Fit', value: 'Newborn to 3 Years'),
        (label: 'Care', value: 'Gentle Machine Washable'),
      ],
      artworkGradient: [Color(0xFFA855F7), AppColors.brandSecondary],
    ),
    MobileProductItem(
      id: 'prod-kids-2',
      name: 'Natural Wood Early Learning Puzzle Blocks',
      category: 'Kids',
      price: 1800,
      originalPrice: 2200,
      rating: 4.9,
      reviewCount: 24,
      shopName: 'Addis Kids Corner',
      marketZone: 'CMC',
      imageUrl:
          'https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          '48-piece Montessori beechwood building and counting block set sanded smooth with rounded edges and painted using child-safe water-based colors.',
      stockCount: 16,
      warranty: 'Non-Toxic Child-Safe Finish',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Pieces', value: '48 Hardwood Blocks + Bag'),
        (label: 'Age Group', value: '18 Months – 6 Years'),
        (label: 'Paint', value: 'Non-Toxic Water-Based'),
        (label: 'Material', value: 'Kiln-Dried Beechwood'),
      ],
      artworkGradient: [Color(0xFFA855F7), AppColors.brandPrimary],
    ),
    MobileProductItem(
      id: 'prod-kids-3',
      name: 'Kids Breathable Playground Sneakers',
      category: 'Kids',
      price: 2950,
      originalPrice: 3400,
      rating: 4.8,
      reviewCount: 31,
      shopName: 'Megenagna Kids Style',
      marketZone: 'Megenagna',
      imageUrl:
          'https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=800&auto=format&fit=crop&q=80',
      galleryImages: [
        'https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1000&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=1000&auto=format&fit=crop&q=80',
      ],
      description:
          'Easy-on hook-and-loop kids sneakers with anti-slip rubber toe cap, soft padded collar, and breathable mesh upper made for school and active play.',
      stockCount: 19,
      warranty: '7-Day Size Exchange',
      deliveryEstimate: 'Same-day Addis Delivery',
      specifications: [
        (label: 'Closure', value: 'Velcro Strap + Elastic Lace'),
        (label: 'Sizes', value: 'EU 24 – 34 Available'),
        (label: 'Sole', value: 'Anti-Slip Flex Rubber'),
        (label: 'Weight', value: '165g Ultra-Light'),
      ],
      artworkGradient: [Color(0xFFC084FC), AppColors.brandSecondary],
    ),
  ];
}
