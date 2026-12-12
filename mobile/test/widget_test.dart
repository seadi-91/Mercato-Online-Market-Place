import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mercatox_mobile/core/theme/app_colors.dart';
import 'package:mercatox_mobile/core/theme/app_theme.dart';
import 'package:mercatox_mobile/features/customer/presentation/models/customer_order_record.dart';
import 'package:mercatox_mobile/features/customer/presentation/screens/customer_home_screen.dart';
import 'package:mercatox_mobile/features/customer/presentation/utils/order_receipt_pdf_service.dart';
import 'package:mercatox_mobile/features/customer/presentation/widgets/customer_home_app_bar.dart';
import 'package:mercatox_mobile/main.dart';
import 'package:mercatox_mobile/shared/widgets/cards/product_card.dart';

void main() {
  testWidgets('MercatoX mobile login, customer home, and register UI flow test', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MercatoXApp());
    await tester.pumpAndSettle();

    // 1. Login screen renders with brand and form fields
    expect(find.text('MercatoX'), findsOneWidget);
    expect(find.text('Sign in to your account'), findsOneWidget);
    expect(find.text('Sign In to Account'), findsOneWidget);

    // 2. Switch to Register tab and verify Role Cards & Supplier Stepper
    await tester.tap(find.text('Create account').first);
    await tester.pumpAndSettle();

    expect(find.text('Select your account role'), findsOneWidget);
    final sellerCard = find.text('Merchant / Seller');
    await tester.ensureVisible(sellerCard);
    await tester.pumpAndSettle();
    await tester.tap(sellerCard);
    await tester.pumpAndSettle();

    final continueBtn = find.text('Continue as Merchant');
    await tester.ensureVisible(continueBtn);
    await tester.pumpAndSettle();
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();
    expect(find.text('Merchant / Seller Register'), findsOneWidget);

    // 3. Switch back to Login and sign in as Customer (customer@gmail.com / cust123)
    final signInTab = find.text('Sign In').first;
    await tester.ensureVisible(signInTab);
    await tester.pumpAndSettle();
    await tester.tap(signInTab);
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), 'customer@gmail.com');
    await tester.enterText(fields.at(1), 'cust123');
    await tester.pumpAndSettle();

    final signInBtn = find.text('Sign In to Account');
    await tester.ensureVisible(signInBtn);
    await tester.pumpAndSettle();
    await tester.tap(signInBtn);
    await tester.pumpAndSettle();

    // 4. Verify navigation to Customer Home Screen and modern bottom nav tabs
    expect(find.text('Selam, Customer'), findsOneWidget);
    expect(find.text('CUSTOMER'), findsOneWidget);
    expect(find.text('Flash Deals'), findsOneWidget);
    expect(find.text('Browse Departments'), findsOneWidget);
    expect(find.text('Daily Deals & Flash Sales'), findsOneWidget);

    // Switch bottom navigation tabs: Cart & Profile -> Sign Out back to Login
    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();
    expect(find.text('Shopping Cart'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('customer@gmail.com'), findsOneWidget);

    final signOutBtn = find.text('Sign Out');
    await tester.ensureVisible(signOutBtn);
    await tester.pumpAndSettle();
    await tester.tap(signOutBtn);
    await tester.pumpAndSettle();
    expect(find.text('Sign in to your account'), findsOneWidget);
  });

  testWidgets('Customer home and explore have no overflow on compact screens', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ValueListenableBuilder<ThemeMode>(
        valueListenable: appThemeModeNotifier,
        builder: (context, mode, _) => MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          home: const MediaQuery(
            data: MediaQueryData(
              size: Size(360, 780),
              textScaler: TextScaler.linear(1.2),
            ),
            child: CustomerHomeScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Top bar should NOT contain notifications bell (moved inside bottom 3-line Menu sidebar)
    expect(find.byIcon(Icons.notifications_none_rounded), findsNothing);

    // Tap 3-line hamburger Menu at the bottom bar -> opens Sidebar Drawer with remaining items
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsOneWidget);
    expect(find.text('ACTIVITY & ALERTS'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('APPEARANCE / THEME'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);

    // Switch theme to Light -> verify appThemeModeNotifier updates and Drawer adopts light bg
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(appThemeModeNotifier.value, ThemeMode.light);
    final lightDrawer = tester.widget<Drawer>(find.byType(Drawer));
    expect(lightDrawer.backgroundColor, AppColors.surfaceLight);

    // Switch to System, then back to Dark
    await tester.tap(find.text('System'));
    await tester.pumpAndSettle();
    expect(appThemeModeNotifier.value, ThemeMode.system);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(appThemeModeNotifier.value, ThemeMode.dark);
    expect(find.text('My Orders & Escrow OTP'), findsOneWidget);
    expect(find.text('CATEGORIES'), findsOneWidget);
    final drawerList = find.descendant(
      of: find.byType(Drawer),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('About MercatoX & Terms'),
      140,
      scrollable: drawerList,
    );
    expect(find.text('App Settings'), findsOneWidget);
    expect(find.text('Payment Methods'), findsOneWidget);
    expect(find.text('24/7 Escrow Help & Support'), findsOneWidget);
    expect(find.text('About MercatoX & Terms'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Close sidebar Drawer before continuing Home checks
    await tester.tapAt(const Offset(340, 200));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -520));
    await tester.pumpAndSettle();
    expect(find.text('Shop by Category'), findsOneWidget);
    expect(find.text('3 curated picks • Swipe horizontally'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('Explore Marketplace'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Cart').last);
    await tester.pumpAndSettle();
    expect(find.text('Shopping Cart'), findsOneWidget);
    expect(find.text('Order Summary'), findsOneWidget);
    expect(find.text('1x'), findsOneWidget);
    expect(find.text('1 × ETB 2,450'), findsOneWidget);
    expect(find.text('Promo Code'), findsOneWidget);
    await tester.tap(find.textContaining('ADDIS200'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    final checkoutBtn = find.textContaining('Checkout • ETB');
    expect(checkoutBtn, findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tap Checkout -> redirects to full CustomerCheckoutScreen with delivery form
    await tester.tap(checkoutBtn);
    await tester.pumpAndSettle();
    expect(find.text('Delivery & Checkout'), findsOneWidget);
    expect(find.text('Recipient Contact Details'), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Fill required street and landmark fields and confirm order
    final checkoutScrollable = find
        .descendant(
          of: find.byType(Form),
          matching: find.byType(Scrollable),
        )
        .first;
    final streetField = find.widgetWithText(
      TextFormField,
      'Woreda / Kebele / Street Name *',
    );
    await tester.scrollUntilVisible(
      streetField,
      180,
      scrollable: checkoutScrollable,
    );
    await tester.enterText(streetField, 'Woreda 03, Cameroon St.');

    final landmarkField = find.widgetWithText(
      TextFormField,
      'House No. / Building / Landmark *',
    );
    await tester.scrollUntilVisible(
      landmarkField,
      180,
      scrollable: checkoutScrollable,
    );
    await tester.enterText(landmarkField, 'House #204, near Edna Mall');
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Confirm Order • ETB'));
    await tester.pumpAndSettle();
    expect(find.text('My Orders & Escrow'), findsOneWidget);
    expect(find.textContaining('Woreda 03, Cameroon St.'), findsWidgets);
    expect(find.text('All Orders'), findsOneWidget);
    expect(find.text('3 orders'), findsOneWidget);
    expect(find.text('Dec 12, 2026'), findsWidgets);
    expect(find.byIcon(Icons.more_vert_rounded), findsWidgets);
    expect(
      tester.getCenter(find.byIcon(Icons.more_vert_rounded).first).dx,
      greaterThan(280),
    );
    expect(tester.takeException(), isNull);

    // Dismiss order confirmation toast before opening left 3-dot dropdown menu
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Open left 3-dot dropdown -> View Detail -> verify full product/photos/time/origin/delivery/payment
    await tester.tap(find.byIcon(Icons.more_vert_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Receipt'), findsOneWidget);
    expect(find.text('Download Receipt'), findsOneWidget);
    expect(find.text('View Detail'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);

    await tester.tap(find.text('View Detail'));
    await tester.pumpAndSettle();
    expect(find.text('Order Details'), findsOneWidget);
    expect(find.textContaining('Order Time:'), findsOneWidget);
    expect(find.textContaining('Ordered Products & Photos'), findsOneWidget);
    expect(find.textContaining('Photo 1 /'), findsOneWidget);
    expect(find.text('PURCHASED FROM'), findsOneWidget);
    expect(find.textContaining('Source Hub:'), findsOneWidget);
    expect(find.text('Payment Status & Summary'), findsOneWidget);
    expect(find.text('Delivery Address & Contact'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Navigate to Receipt from Order Detail screen, test Print Options & Download PDF
    await tester.tap(find.text('View Receipt'));
    await tester.pumpAndSettle();
    expect(find.text('Order Receipt'), findsOneWidget);
    expect(find.text('MERCATOX ETHIOPIA'), findsOneWidget);
    expect(find.text('Print Receipt'), findsOneWidget);
    expect(find.text('Download PDF'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Print Receipt'));
    await tester.pumpAndSettle();
    expect(find.text('Print Order Receipt'), findsOneWidget);
    await tester.tap(find.text('80mm Thermal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Print Now'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sent to print (80mm Thermal)'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Download PDF'));
    await tester.pumpAndSettle();
    expect(find.textContaining('PDF ready:'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Pop Receipt -> pop Order Detail -> test Delete confirmation dialog
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Tapping Delete asks confirmation first (does NOT delete automatically)
    await tester.tap(find.byIcon(Icons.more_vert_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Order?'), findsOneWidget);
    expect(find.textContaining('Are you sure you want to delete order'), findsOneWidget);
    expect(find.text('3 orders'), findsOneWidget);

    // Tapping Cancel keeps the order intact
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('3 orders'), findsOneWidget);

    // Re-open Delete and confirm -> removes order
    await tester.tap(find.byIcon(Icons.more_vert_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Order'));
    await tester.pumpAndSettle();
    expect(find.text('2 orders'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Go back to Home and open Product Detail Page from a product card
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    final prodFinder = find
        .text('Flagship Pro 5G Smartphone (256GB / 12GB RAM)')
        .first;
    await tester.ensureVisible(prodFinder);
    await tester.pumpAndSettle();
    await tester.tap(prodFinder);
    await tester.pumpAndSettle();
    expect(find.text('Product Photos (3)'), findsOneWidget);
    expect(find.text('1 / 3'), findsOneWidget);
    expect(find.text('Product Details'), findsOneWidget);
    expect(find.text('Specifications'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Pop Product Detail and inspect Profile & Settings pages on compact 360x780 @ 1.2x
    await tester.tap(find.byIcon(Icons.arrow_back_rounded).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Dawit Kebede'), findsNWidgets(2));
    expect(find.text('Account Details'), findsOneWidget);
    expect(find.text('Delivery & Payment Preferences'), findsOneWidget);
    expect(find.text('+251 911 234 567'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Open dedicated Settings page from Profile header button
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    expect(find.text('Settings & Preferences'), findsOneWidget);
    expect(find.text('APPEARANCE & DISPLAY'), findsOneWidget);
    expect(find.text('NOTIFICATIONS & ALERTS'), findsOneWidget);
    expect(find.text('SECURITY & ESCROW PRIVACY'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Pop back to Profile and verify Wishlist screen renders cleanly at 360x780 @ 1.2x
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();
    final savedFavTile = find.text('Saved Favorites');
    await tester.ensureVisible(savedFavTile);
    await tester.pumpAndSettle();
    await tester.tap(savedFavTile);
    await tester.pumpAndSettle();
    expect(find.text('My Wishlist'), findsOneWidget);
    expect(find.text('Move All to Cart (2)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Wishlist supports trash, clear all, move to cart, and auto-removal', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        home: const CustomerHomeScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Tap top AppBar Wishlist button -> opens CustomerWishlistScreen with 2 saved items
    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('My Wishlist'), findsOneWidget);
    expect(find.text('Move to Cart'), findsNothing);
    expect(find.text('Move All to Cart (2)'), findsOneWidget);
    expect(
      find.text('Flagship Pro 5G Smartphone (256GB / 12GB RAM)'),
      findsOneWidget,
    );

    // 2. Delete an individual wishlist product with red trash icon -> drops to 1 item
    await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Move All to Cart (1)'), findsOneWidget);

    // 3. Move remaining item(s) to cart -> automatically removes from wishlist
    await tester.tap(find.text('Move All to Cart (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Your Wishlist is Empty'), findsOneWidget);
    expect(find.textContaining('Go to Cart ('), findsOneWidget);

    // 4. Return to Home, favorite a product, then add it to cart -> auto-removed from wishlist
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();

    final phoneCard = find
        .text('Flagship Pro 5G Smartphone (256GB / 12GB RAM)')
        .first;
    await tester.ensureVisible(phoneCard);
    await tester.pumpAndSettle();
    await tester.tap(phoneCard);
    await tester.pumpAndSettle();

    // Favorite inside Product Detail, then back out
    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded).first);
    await tester.pumpAndSettle();

    // Scroll back up to AppBar, open Wishlist and verify product is there
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 900));
    await tester.pumpAndSettle();
    final appBarWishlistBtn = find.descendant(
      of: find.byType(CustomerHomeAppBar),
      matching: find.byIcon(Icons.favorite_border_rounded),
    );
    await tester.ensureVisible(appBarWishlistBtn);
    await tester.pumpAndSettle();
    await tester.tap(appBarWishlistBtn);
    await tester.pumpAndSettle();
    expect(find.text('Move All to Cart (1)'), findsOneWidget);

    // Tap product card in Wishlist -> Add to Cart inside Detail -> auto-removes from Wishlist
    await tester.tap(
      find.text('Flagship Pro 5G Smartphone (256GB / 12GB RAM)').first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Add to Cart •'));
    await tester.pumpAndSettle();
    expect(find.text('Your Wishlist is Empty'), findsOneWidget);

    // 5. Pop back, favorite a ProductCard, move via icon-only Cart button, then test Clear All
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    // ProductCard cart buttons must NOT display a green count badge on Home/Explore
    expect(
      find.descendant(
        of: find.byType(ProductCard),
        matching: find.text('1'),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(ProductCard),
        matching: find.text('2'),
      ),
      findsNothing,
    );
    final firstCardHeart = find.descendant(
      of: find.byType(ProductCard).first,
      matching: find.byIcon(Icons.favorite_border_rounded),
    );
    await tester.ensureVisible(firstCardHeart);
    await tester.pumpAndSettle();
    await tester.tap(firstCardHeart);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 900));
    await tester.pumpAndSettle();
    await tester.ensureVisible(appBarWishlistBtn);
    await tester.pumpAndSettle();
    await tester.tap(appBarWishlistBtn);
    await tester.pumpAndSettle();
    expect(find.text('Move All to Cart (1)'), findsOneWidget);

    // Tap icon-only cart button on card -> moves to cart & clears from wishlist
    await tester.tap(find.byIcon(Icons.add_shopping_cart_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Your Wishlist is Empty'), findsOneWidget);

    // Pop back, favorite again, open Wishlist, and test Clear All
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded).first);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    // ProductCard cart buttons must NOT display a green count badge on Home/Explore
    expect(
      find.descendant(
        of: find.byType(ProductCard),
        matching: find.text('1'),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(ProductCard),
        matching: find.text('2'),
      ),
      findsNothing,
    );
    await tester.ensureVisible(firstCardHeart);
    await tester.pumpAndSettle();
    await tester.tap(firstCardHeart);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 900));
    await tester.pumpAndSettle();
    await tester.ensureVisible(appBarWishlistBtn);
    await tester.pumpAndSettle();
    await tester.tap(appBarWishlistBtn);
    await tester.pumpAndSettle();
    expect(find.text('Clear All'), findsOneWidget);
    await tester.tap(find.text('Clear All'));
    await tester.pumpAndSettle();
    expect(find.text('Your Wishlist is Empty'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('OrderReceiptPdfService generates valid A4 and 80mm thermal PDF bytes', () async {
    final order = CustomerOrderRecord(
      number: 'MX-2026-9041',
      title: 'Yirgacheffe Specialty Coffee (2kg)',
      status: 'IN TRANSIT',
      escrowStatus: 'ESCROW HELD',
      paymentMethod: 'Telebirr SuperApp',
      deliveryAddress: 'Bole Medhanialem, Addis Ababa',
      recipientName: 'Dawit Kebede',
      recipientPhone: '+251 911 234 567',
      orderDate: 'Dec 12, 2026',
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
          imageUrl: 'https://example.com/coffee.jpg',
        ),
      ],
    );

    final a4Bytes = await OrderReceiptPdfService.buildReceiptPdf(
      order,
      customerEmail: 'customer@gmail.com',
      thermal80mm: false,
    );
    expect(a4Bytes.length, greaterThan(500));
    expect(String.fromCharCodes(a4Bytes.take(5)), '%PDF-');

    final thermalBytes = await OrderReceiptPdfService.buildReceiptPdf(
      order,
      customerEmail: 'customer@gmail.com',
      thermal80mm: true,
    );
    expect(thermalBytes.length, greaterThan(500));
    expect(String.fromCharCodes(thermalBytes.take(5)), '%PDF-');
  });
}
