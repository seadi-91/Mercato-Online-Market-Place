import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../models/customer_order_record.dart';

/// Complete Order Detail Screen showing order timestamp (exact date & time),
/// every ordered product with all its photos, store & market hub origin,
/// payment status & breakdown, and full recipient & delivery address info.
class CustomerOrderDetailScreen extends StatelessWidget {
  final CustomerOrderRecord order;
  final String customerEmail;
  final VoidCallback onViewReceipt;
  final VoidCallback onDownloadPdf;

  const CustomerOrderDetailScreen({
    super.key,
    required this.order,
    required this.customerEmail,
    required this.onViewReceipt,
    required this.onDownloadPdf,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final emerald = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;
    final stage = order.trackingStage;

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Details',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: AppColors.inkPrimary(context),
              ),
            ),
            Text(
              order.number,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'View Receipt',
            onPressed: onViewReceipt,
            icon: Icon(
              Icons.receipt_long_rounded,
              size: 20,
              color: AppColors.inkPrimary(context),
            ),
          ),
          IconButton(
            tooltip: 'Download PDF',
            onPressed: onDownloadPdf,
            icon: Icon(
              Icons.picture_as_pdf_rounded,
              size: 20,
              color: accent,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Order Status, Exact Date & Exact Time Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceBg(context),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.adaptiveBorderSubtle(context),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: order.statusColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            stage >= 3
                                ? Icons.verified_rounded
                                : Icons.local_shipping_outlined,
                            size: 19,
                            color: order.statusColor,
                          ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.number,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.inkPrimary(context),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Ordered ${order.formattedDateOnly} at ${order.formattedTimeOnly}',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.inkMuted(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: order.statusColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(
                              color: order.statusColor.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            order.status,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: order.statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _DetailProgressRow(
                      activeStage: stage,
                      accentColor: order.statusColor,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.adaptiveGlass(context),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: AppColors.adaptiveBorderSubtle(context),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 15,
                            color: accent,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              'Order Time: ${order.formattedTimeOnly} (${order.formattedDateOnly})',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.inkSecondary(context),
                              ),
                            ),
                          ),
                          Text(
                            order.otp,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: order.statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // 2. Ordered Products, All Photos & Store/Market Origin
              _DetailSectionTitle(
                'Ordered Products & Photos (${order.items.length})',
              ),
              const SizedBox(height: 8),
              ...order.items.map(
                (item) => _OrderedProductDetailCard(
                  item: item,
                  accentColor: accent,
                ),
              ),
              const SizedBox(height: 10),

              // 3. Payment Status & Summary
              const _DetailSectionTitle('Payment Status & Summary'),
              const SizedBox(height: 8),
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
                        Flexible(
                          child: Container(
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
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 13,
                                  color: emerald,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    order.paymentStatus,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: emerald,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            order.paymentMethod,
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _DetailInfoRow(
                      label: 'Escrow Protection',
                      value: order.escrowStatus,
                      valueColor: emerald,
                    ),
                    _DetailInfoRow(
                      label: 'Subtotal',
                      value: formatEtb(order.subtotal),
                    ),
                    _DetailInfoRow(
                      label: 'Delivery Fee',
                      value: order.deliveryFee == 0
                          ? 'FREE'
                          : formatEtb(order.deliveryFee),
                      valueColor: order.deliveryFee == 0 ? emerald : null,
                    ),
                    if (order.discount > 0)
                      _DetailInfoRow(
                        label: 'Promo Discount',
                        value: '-${formatEtb(order.discount)}',
                        valueColor: emerald,
                      ),
                    Divider(
                      height: 16,
                      color: AppColors.adaptiveBorderSubtle(context),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Total Paid',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                        ),
                        Text(
                          formatEtb(order.totalAmount),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // 4. Delivery Address & Recipient Information
              const _DetailSectionTitle('Delivery Address & Contact'),
              const SizedBox(height: 8),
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
                    _DetailIconRow(
                      icon: Icons.person_outline_rounded,
                      label: 'Recipient Name',
                      value: order.recipientName,
                    ),
                    _DetailIconRow(
                      icon: Icons.phone_outlined,
                      label: 'Phone Number',
                      value: order.recipientPhone,
                    ),
                    _DetailIconRow(
                      icon: Icons.email_outlined,
                      label: 'Customer Email',
                      value: customerEmail,
                    ),
                    _DetailIconRow(
                      icon: Icons.location_on_outlined,
                      label: 'Delivery Address',
                      value: order.deliveryAddress,
                    ),
                    if (order.landmark.trim().isNotEmpty)
                      _DetailIconRow(
                        icon: Icons.home_work_outlined,
                        label: 'Landmark / Note',
                        value: order.landmark,
                      ),
                    _DetailIconRow(
                      icon: Icons.local_shipping_outlined,
                      label: 'Delivery Speed',
                      value: order.deliverySpeed,
                    ),
                    _DetailIconRow(
                      icon: Icons.access_time_rounded,
                      label: 'Delivery Window',
                      value: order.timeWindow,
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 11, 16, 12),
        decoration: BoxDecoration(
          color: AppColors.cardBg(context),
          border: Border(
            top: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onViewReceipt,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 46),
                    side: BorderSide(color: accent.withValues(alpha: 0.45)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    foregroundColor: accent,
                  ),
                  icon: const Icon(Icons.receipt_long_rounded, size: 17),
                  label: const Text(
                    'View Receipt',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  clipBehavior: Clip.antiAlias,
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryCtaGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: onDownloadPdf,
                      child: const SizedBox(
                        height: 46,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.download_rounded,
                              size: 17,
                              color: Colors.white,
                            ),
                            SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Download PDF',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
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

class _OrderedProductDetailCard extends StatefulWidget {
  final CustomerOrderItem item;
  final Color accentColor;

  const _OrderedProductDetailCard({
    required this.item,
    required this.accentColor,
  });

  @override
  State<_OrderedProductDetailCard> createState() =>
      _OrderedProductDetailCardState();
}

class _OrderedProductDetailCardState extends State<_OrderedProductDetailCard> {
  late final PageController _pageController;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.item.allImages;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Photos Gallery
          SizedBox(
            height: 185,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  onPageChanged: (idx) => setState(() => _activeIndex = idx),
                  itemBuilder: (context, idx) =>
                      ProductPhotoView(imageUrl: images[idx]),
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      'Photo ${_activeIndex + 1} / ${images.length}',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Clickable Thumbnails when multiple photos exist
          if (images.length > 1)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, idx) {
                    final selected = idx == _activeIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() => _activeIndex = idx);
                        _pageController.animateToPage(
                          idx,
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        width: 48,
                        height: 48,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? widget.accentColor
                                : AppColors.adaptiveBorderSubtle(context),
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: ProductPhotoView(imageUrl: images[idx]),
                      ),
                    );
                  },
                ),
              ),
            ),

          // Product Title, Qty, Price & Purchased-From Origin Info
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.item.name,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.inkPrimary(context),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brandPrimary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        'Qty: ${widget.item.qty}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: widget.accentColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${formatEtb(widget.item.unitPrice)} each',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatEtb(widget.item.lineTotal),
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: widget.accentColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: AppColors.adaptiveGlass(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.adaptiveBorderSubtle(context),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PURCHASED FROM',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: AppColors.inkSubtle(context),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.storefront_rounded,
                            size: 15,
                            color: widget.accentColor,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              'Store: ${widget.item.shopName}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.inkPrimary(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.place_outlined,
                            size: 15,
                            color: AppColors.inkMuted(context),
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              'Source Hub: ${widget.item.marketZone}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.inkSecondary(context),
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
        ],
      ),
    );
  }
}

class _DetailSectionTitle extends StatelessWidget {
  final String text;

  const _DetailSectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w800,
        color: AppColors.inkPrimary(context),
      ),
    );
  }
}

class _DetailInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailInfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.inkMuted(context),
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppColors.inkPrimary(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailIconRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _DetailIconRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.adaptiveBorderSubtle(context),
                ),
              ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.accentText(context)),
          const SizedBox(width: 9),
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.inkMuted(context),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.inkPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailProgressRow extends StatelessWidget {
  final int activeStage;
  final Color accentColor;

  const _DetailProgressRow({
    required this.activeStage,
    required this.accentColor,
  });

  static const _steps = ['Paid', 'Packed', 'Transit', 'Delivered'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          final stepIndex = i ~/ 2;
          final filled = stepIndex < activeStage;
          return Expanded(
            child: Container(
              height: 2.5,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: filled
                    ? accentColor
                    : AppColors.adaptiveBorder(context),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          );
        }

        final idx = i ~/ 2;
        final done = idx <= activeStage;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? accentColor : AppColors.adaptiveGlass(context),
                border: Border.all(
                  color: done
                      ? accentColor
                      : AppColors.adaptiveBorder(context),
                ),
              ),
              child: done
                  ? const Icon(Icons.check_rounded, size: 9, color: Colors.white)
                  : null,
            ),
            const SizedBox(height: 3),
            Text(
              _steps[idx],
              style: TextStyle(
                fontSize: 9,
                fontWeight: done ? FontWeight.w700 : FontWeight.w500,
                color: done
                    ? AppColors.inkPrimary(context)
                    : AppColors.inkSubtle(context),
              ),
            ),
          ],
        );
      }),
    );
  }
}
