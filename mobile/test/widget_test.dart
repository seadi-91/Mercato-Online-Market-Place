import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mercatox_mobile/core/theme/app_colors.dart';
import 'package:mercatox_mobile/core/theme/app_theme.dart';
import 'package:mercatox_mobile/features/customer/presentation/screens/customer_home_screen.dart';
import 'package:mercatox_mobile/main.dart';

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
    expect(find.textContaining('Woreda 03, Cameroon St.'), findsOneWidget);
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
  });
}
