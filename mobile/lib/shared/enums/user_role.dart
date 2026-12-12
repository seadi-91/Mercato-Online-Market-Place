import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

/// Account roles available during MercatoX registration & authentication.
enum UserRole {
  customer,
  seller,
  supplier;

  String get backendValue {
    switch (this) {
      case UserRole.customer:
        return 'CUSTOMER';
      case UserRole.seller:
        return 'SELLER';
      case UserRole.supplier:
        return 'SUPPLIER';
    }
  }

  String get title {
    switch (this) {
      case UserRole.customer:
        return 'Customer / Buyer';
      case UserRole.seller:
        return 'Merchant / Seller';
      case UserRole.supplier:
        return 'Supplier / Wholesaler';
    }
  }

  String get shortTitle {
    switch (this) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.seller:
        return 'Merchant';
      case UserRole.supplier:
        return 'Supplier';
    }
  }

  String get badge {
    switch (this) {
      case UserRole.customer:
        return 'Retail & Wholesale';
      case UserRole.seller:
        return 'Storefront Owner';
      case UserRole.supplier:
        return 'B2B Bulk Hub';
    }
  }

  String get shortDescription {
    switch (this) {
      case UserRole.customer:
        return 'Individual shopper or corporate buyer placing orders';
      case UserRole.seller:
        return 'Retail shop, boutique, or commercial trader';
      case UserRole.supplier:
        return 'Primary bulk importer, factory manufacturer, or master distributor';
    }
  }

  String get registrationSubtitle {
    switch (this) {
      case UserRole.customer:
        return 'Enter your contact details to start shopping on MercatoX';
      case UserRole.seller:
        return 'Fulfill business & legal trade details for verified merchant access';
      case UserRole.supplier:
        return 'Register as a verified wholesale distributor, factory, or bulk importer';
    }
  }

  List<String> get features {
    switch (this) {
      case UserRole.customer:
        return const [
          'Access 10,000+ verified Ethiopian merchants',
          'Instant Telebirr & Chapa checkout',
          'Real-time shipment tracking to your door',
        ];
      case UserRole.seller:
        return const [
          'Deploy verified digital store in Merkato, Bole or online',
          'Storefront catalog management & local sales',
          'Direct bank & Telebirr automated payouts',
        ];
      case UserRole.supplier:
        return const [
          'Wholesale volume distribution & container-level pricing tiers',
          'Direct merchant purchase orders & escrow-guaranteed contracts',
          'Commercial tax invoice (TIN/VAT) & dry port logistics dispatch',
        ];
    }
  }

  IconData get icon {
    switch (this) {
      case UserRole.customer:
        return Icons.shopping_bag_outlined;
      case UserRole.seller:
        return Icons.storefront_outlined;
      case UserRole.supplier:
        return Icons.factory_outlined;
    }
  }

  Color get accentColor {
    switch (this) {
      case UserRole.customer:
        return AppColors.brandSecondary;
      case UserRole.seller:
        return AppColors.brandWholesale;
      case UserRole.supplier:
        return AppColors.brandRetail;
    }
  }

  LinearGradient get actionGradient {
    switch (this) {
      case UserRole.customer:
        return const LinearGradient(
          colors: [
            AppColors.brandSecondary,
            AppColors.brandPrimaryHover,
            AppColors.brandPrimary,
          ],
        );
      case UserRole.seller:
        return const LinearGradient(
          colors: [
            AppColors.brandWholesale,
            Color(0xFFEA580C),
            AppColors.brandPrimary,
          ],
        );
      case UserRole.supplier:
        return const LinearGradient(
          colors: [
            AppColors.brandRetail,
            Color(0xFF0D9488),
            AppColors.brandPrimary,
          ],
        );
    }
  }
}
