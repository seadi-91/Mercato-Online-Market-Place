import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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
    expect(find.text('CUSTOMER'), findsOneWidget);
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
}
