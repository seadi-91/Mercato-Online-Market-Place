import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Clean, adaptive MercatoX Shopping Cart with item list, red delete icons, promo pills,
/// distinct Order Summary card, payment selector, and full-width checkout CTA.
class CustomerCartView extends StatelessWidget {
  final List<({MobileProductItem product, int qty})> cartEntries;
  final List<MobileProductItem> recommendedProducts;
  final int totalCartCount;
  final String selectedZone;
  final String selectedPaymentMethod;
  final String? appliedPromoCode;
  final List<({String id, String label, IconData icon})> paymentMethods;
  final VoidCallback onZoneTap;
  final VoidCallback onBrowseTap;
  final VoidCallback onClearCart;
  final ValueChanged<MobileProductItem> onProductTap;
  final ValueChanged<String> onIncrementQty;
  final ValueChanged<String> onDecrementQty;
  final ValueChanged<String> onRemoveItem;
  final ValueChanged<MobileProductItem> onAddRecommended;
  final ValueChanged<String> onSelectPaymentMethod;
  final ValueChanged<String?> onSelectPromoCode;
  final void Function(double total, double savings) onCheckout;

  const CustomerCartView({
    super.key,
    required this.cartEntries,
    required this.recommendedProducts,
    required this.totalCartCount,
    required this.selectedZone,
    required this.selectedPaymentMethod,
    required this.appliedPromoCode,
    required this.paymentMethods,
    required this.onZoneTap,
    required this.onBrowseTap,
    required this.onClearCart,
    required this.onProductTap,
    required this.onIncrementQty,
    required this.onDecrementQty,
    required this.onRemoveItem,
    required this.onAddRecommended,
    required this.onSelectPaymentMethod,
    required this.onSelectPromoCode,
    required this.onCheckout,
  });

  static const double _freeDeliveryThreshold = 5000.0;
  static const double _standardDeliveryFee = 180.0;

  double _computePromoDiscount(double subtotal) {
    if (appliedPromoCode == 'ADDIS200' && subtotal >= 1000) {
      return 200;
    }
    if (appliedPromoCode == 'BUNA10') {
      return (subtotal * 0.10).roundToDouble();
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final subtotal = cartEntries.fold<double>(
      0,
      (sum, entry) => sum + entry.product.price * entry.qty,
    );
    final originalSavings = cartEntries.fold<double>(0, (sum, entry) {
      final orig = entry.product.originalPrice ?? entry.product.price;
      return sum +
          ((orig > entry.product.price)
              ? (orig - entry.product.price) * entry.qty
              : 0);
    });
    final promoDiscount = _computePromoDiscount(subtotal);
    final freeDelivery = subtotal >= _freeDeliveryThreshold;
    final deliveryFee = cartEntries.isEmpty || freeDelivery
        ? 0.0
        : _standardDeliveryFee;
    final total = (subtotal - promoDiscount + deliveryFee).clamp(
      0.0,
      double.infinity,
    );
    final totalSavings =
        originalSavings +
        promoDiscount +
        (freeDelivery ? _standardDeliveryFee : 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Clean Top Header
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shopping Cart',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.inkPrimary(context),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$totalCartCount item(s) in your bag',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.inkMuted(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (cartEntries.isNotEmpty) ...[
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: onClearCart,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceBg(context),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.adaptiveBorderSubtle(context),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          size: 14,
                          color: isDark
                              ? AppColors.errorLight
                              : AppColors.error,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Clear',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.errorLight
                                : AppColors.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),

        // Scrollable Cart Content
        Expanded(
          child: cartEntries.isEmpty
              ? _EmptyCartState(onBrowseTap: onBrowseTap)
              : ListView(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 20),
                  children: [
                    // Cart Item Cards
                    ...cartEntries.map(
                      (entry) => _CartProductTile(
                        product: entry.product,
                        qty: entry.qty,
                        onTap: () => onProductTap(entry.product),
                        onDecrement: () => onDecrementQty(entry.product.id),
                        onIncrement: () => onIncrementQty(entry.product.id),
                        onRemove: () => onRemoveItem(entry.product.id),
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Promo Code Selector
                    _PromoCodeRow(
                      subtotal: subtotal,
                      appliedPromoCode: appliedPromoCode,
                      onSelectPromoCode: onSelectPromoCode,
                    ),

                    const SizedBox(height: 14),

                    // Dedicated Unique Order Summary Card
                    _OrderSummaryCard(
                      cartEntries: cartEntries,
                      totalCartCount: totalCartCount,
                      subtotal: subtotal,
                      promoDiscount: promoDiscount,
                      appliedPromoCode: appliedPromoCode,
                      deliveryFee: deliveryFee,
                      total: total,
                      selectedZone: selectedZone,
                      selectedPaymentMethod: selectedPaymentMethod,
                      paymentMethods: paymentMethods,
                      onZoneTap: onZoneTap,
                      onSelectPaymentMethod: onSelectPaymentMethod,
                    ),
                  ],
                ),
        ),

        // Full-Width Clean Bottom Checkout Bar
        if (cartEntries.isNotEmpty)
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
            decoration: BoxDecoration(
              color: AppColors.cardBg(context),
              border: Border(
                top: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.40 : 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: PrimaryButton(
              label: 'Checkout • ${formatEtb(total)}',
              trailingIcon: Icons.arrow_forward_rounded,
              onPressed: () => onCheckout(total, totalSavings),
            ),
          ),
      ],
    );
  }
}

class _EmptyCartState extends StatelessWidget {
  final VoidCallback onBrowseTap;

  const _EmptyCartState({required this.onBrowseTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceBg(context),
                border: Border.all(color: AppColors.adaptiveBorder(context)),
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 32,
                color: AppColors.accentText(context),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your bag is empty',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppColors.inkPrimary(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Add products from Home or Explore to view your order summary and checkout.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.inkMuted(context),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 210,
              child: PrimaryButton(
                label: 'Browse Marketplace',
                leadingIcon: Icons.storefront_rounded,
                onPressed: onBrowseTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartProductTile extends StatelessWidget {
  final MobileProductItem product;
  final int qty;
  final VoidCallback onTap;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onRemove;

  const _CartProductTile({
    required this.product,
    required this.qty,
    required this.onTap,
    required this.onDecrement,
    required this.onIncrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final lineTotal = product.price * qty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceBg(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 84,
              height: 84,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.cardBg(context),
              ),
              child: ProductPhotoView(
                imageUrl: product.imageUrl,
                placeholderColors: product.artworkGradient,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkPrimary(context),
                            height: 1.25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: onRemove,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.error.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.error.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            size: 16,
                            color: isDark
                                ? AppColors.errorLight
                                : AppColors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.shopName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.inkMuted(context),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          formatEtb(lineTotal),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.scaffoldBg(context),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.adaptiveBorder(context),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _StepperIconTap(
                              icon: Icons.remove_rounded,
                              color: AppColors.inkSecondary(context),
                              onTap: onDecrement,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Text(
                                '$qty',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.inkPrimary(context),
                                ),
                              ),
                            ),
                            _StepperIconTap(
                              icon: Icons.add_rounded,
                              color: AppColors.accentText(context),
                              onTap: onIncrement,
                            ),
                          ],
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
    );
  }
}

class _StepperIconTap extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _StepperIconTap({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 28,
        height: 28,
        child: Icon(icon, size: 15, color: color),
      ),
    );
  }
}

class _PromoCodeRow extends StatelessWidget {
  final double subtotal;
  final String? appliedPromoCode;
  final ValueChanged<String?> onSelectPromoCode;

  const _PromoCodeRow({
    required this.subtotal,
    required this.appliedPromoCode,
    required this.onSelectPromoCode,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    const vouchers = [
      (code: 'ADDIS200', title: '-ETB 200', minOrder: 1000.0),
      (code: 'BUNA10', title: '-10%', minOrder: 0.0),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_offer_outlined,
            size: 15,
            color: isDark
                ? AppColors.brandWholesaleLight
                : AppColors.brandWholesaleHover,
          ),
          const SizedBox(width: 8),
          Text(
            'Promo Code',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.inkSecondary(context),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: 6,
              runSpacing: 6,
              children: vouchers.map((v) {
                final eligible = subtotal >= v.minOrder;
                final applied = appliedPromoCode == v.code && eligible;
                return GestureDetector(
                  onTap: eligible
                      ? () => onSelectPromoCode(applied ? null : v.code)
                      : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4.5,
                    ),
                    decoration: BoxDecoration(
                      color: applied
                          ? AppColors.brandWholesale.withValues(alpha: 0.18)
                          : AppColors.scaffoldBg(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: applied
                            ? AppColors.brandWholesale
                            : AppColors.adaptiveBorder(context),
                      ),
                    ),
                    child: Text(
                      '${v.code} (${v.title})',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: applied
                            ? (isDark
                                  ? AppColors.brandWholesaleLight
                                  : AppColors.brandWholesaleHover)
                            : (eligible
                                  ? AppColors.inkPrimary(context)
                                  : AppColors.inkSubtle(context)),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  final List<({MobileProductItem product, int qty})> cartEntries;
  final int totalCartCount;
  final double subtotal;
  final double promoDiscount;
  final String? appliedPromoCode;
  final double deliveryFee;
  final double total;
  final String selectedZone;
  final String selectedPaymentMethod;
  final List<({String id, String label, IconData icon})> paymentMethods;
  final VoidCallback onZoneTap;
  final ValueChanged<String> onSelectPaymentMethod;

  const _OrderSummaryCard({
    required this.cartEntries,
    required this.totalCartCount,
    required this.subtotal,
    required this.promoDiscount,
    required this.appliedPromoCode,
    required this.deliveryFee,
    required this.total,
    required this.selectedZone,
    required this.selectedPaymentMethod,
    required this.paymentMethods,
    required this.onZoneTap,
    required this.onSelectPaymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final retailColor = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.brandSecondaryLight.withValues(alpha: isDark ? 0.55 : 0.65),
            AppColors.brandPrimaryLight.withValues(alpha: isDark ? 0.42 : 0.55),
            AppColors.brandSecondary.withValues(alpha: isDark ? 0.25 : 0.35),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.brandPrimary.withValues(alpha: isDark ? 0.24 : 0.14),
            blurRadius: 24,
            spreadRadius: 1,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: AppColors.brandSecondary.withValues(alpha: isDark ? 0.14 : 0.10),
            blurRadius: 14,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.3),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.7),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [
                    Color(0xFF182039),
                    Color(0xFF0F1629),
                    Color(0xFF0A1422),
                  ]
                : const [
                    Color(0xFFFFFFFF),
                    Color(0xFFF5F7FF),
                    Color(0xFFECFEFF),
                  ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryCtaGradient,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.brandSecondary.withValues(alpha: 0.28),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Order Summary',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkPrimary(context),
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onZoneTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brandSecondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                        color: AppColors.brandSecondaryLight.withValues(
                          alpha: 0.30,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 12,
                          color: accent,
                        ),
                        const SizedBox(width: 3),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 108),
                          child: Text(
                            selectedZone,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...cartEntries.map((entry) {
              final lineTotal = entry.product.price * entry.qty;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brandPrimary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.brandPrimaryLight.withValues(
                            alpha: 0.30,
                          ),
                        ),
                      ),
                      child: Text(
                        '${entry.qty}x',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.inkPrimary(context),
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${entry.qty} × ${formatEtb(entry.product.price)}',
                            style: TextStyle(
                              fontSize: 10.5,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      formatEtb(lineTotal),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkPrimary(context),
                      ),
                    ),
                  ],
                ),
              );
            }),
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 12),
              child: Divider(
                height: 1,
                color: AppColors.adaptiveBorderSubtle(context),
              ),
            ),
            _SummaryLine(
              label:
                  'Subtotal ($totalCartCount item${totalCartCount == 1 ? '' : 's'})',
              value: formatEtb(subtotal),
            ),
            if (promoDiscount > 0) ...[
              const SizedBox(height: 8),
              _SummaryLine(
                label: 'Promo (${appliedPromoCode ?? ''})',
                value: '-${formatEtb(promoDiscount)}',
                valueColor: retailColor,
              ),
            ],
            const SizedBox(height: 8),
            _SummaryLine(
              label: 'Delivery Fee',
              value: deliveryFee == 0 ? 'Free' : formatEtb(deliveryFee),
              valueColor: deliveryFee == 0
                  ? retailColor
                  : AppColors.inkPrimary(context),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Divider(
                height: 1,
                color: AppColors.adaptiveBorder(context),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.28)
                    : AppColors.brandPrimary.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.brandSecondaryLight.withValues(alpha: 0.25),
                ),
              ),
              child: _SummaryLine(
                label: 'Total Amount',
                value: formatEtb(total),
                isBold: true,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Pay With',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.inkSecondary(context),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(paymentMethods.length, (i) {
                final pm = paymentMethods[i];
                final active = selectedPaymentMethod == pm.id;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onSelectPaymentMethod(pm.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      margin: EdgeInsets.only(
                        right: i < paymentMethods.length - 1 ? 8 : 0,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.brandPrimary.withValues(
                                alpha: isDark ? 0.20 : 0.12,
                              )
                            : AppColors.surfaceBg(context),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: active
                              ? accent
                              : AppColors.adaptiveBorderSubtle(context),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            pm.icon,
                            size: 14,
                            color: active ? accent : AppColors.inkMuted(context),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              pm.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: active
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: active
                                    ? AppColors.inkPrimary(context)
                                    : AppColors.inkSecondary(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 13.5,
                  color: retailColor,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '100% MercatoX Escrow protected until delivery OTP verification.',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: AppColors.inkMuted(context),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _SummaryLine({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isBold ? 14 : 12.5,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
              color: isBold
                  ? AppColors.inkPrimary(context)
                  : AppColors.inkMuted(context),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color:
                valueColor ??
                (isBold
                    ? AppColors.accentText(context)
                    : AppColors.inkPrimary(context)),
          ),
        ),
      ],
    );
  }
}
