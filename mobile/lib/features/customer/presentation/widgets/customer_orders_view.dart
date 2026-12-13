import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../models/customer_order_record.dart';

/// Modern Customer Orders & Escrow Tracking Page sorted and grouped by date,
/// with a left-aligned 3-dot dropdown menu (`Receipt`, `Download Receipt`,
/// `View Detail`, `Delete`) on every order card.
class CustomerOrdersView extends StatefulWidget {
  final List<CustomerOrderRecord> orders;
  final ValueChanged<CustomerOrderRecord> onViewReceipt;
  final ValueChanged<CustomerOrderRecord> onDownloadPdf;
  final ValueChanged<CustomerOrderRecord> onViewDetail;
  final ValueChanged<CustomerOrderRecord> onDeleteOrder;

  const CustomerOrdersView({
    super.key,
    required this.orders,
    required this.onViewReceipt,
    required this.onDownloadPdf,
    required this.onViewDetail,
    required this.onDeleteOrder,
  });

  @override
  State<CustomerOrdersView> createState() => _CustomerOrdersViewState();
}

class _CustomerOrdersViewState extends State<CustomerOrdersView> {
  String _selectedFilter = 'ALL';

  static const _filters = [
    (id: 'ALL', label: 'All Orders'),
    (id: 'ACTIVE', label: 'Active'),
    (id: 'DELIVERED', label: 'Delivered'),
  ];

  List<CustomerOrderRecord> get _sortedFilteredOrders {
    final list = switch (_selectedFilter) {
      'DELIVERED' => widget.orders
          .where((o) => o.status.toUpperCase().contains('DELIVERED'))
          .toList(),
      'ACTIVE' => widget.orders
          .where((o) => !o.status.toUpperCase().contains('DELIVERED'))
          .toList(),
      _ => List<CustomerOrderRecord>.from(widget.orders),
    };
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  /// Groups date-sorted orders under calendar date headers (`Dec 12, 2026`, etc.).
  List<({String dateLabel, List<CustomerOrderRecord> items})> _groupByDate(
    List<CustomerOrderRecord> sorted,
  ) {
    final groups = <String, List<CustomerOrderRecord>>{};
    final labels = <String, String>{};
    for (final ord in sorted) {
      final key = ord.dateGroupKey;
      groups.putIfAbsent(key, () => []).add(ord);
      labels[key] = ord.formattedDateOnly;
    }
    return groups.entries
        .map((e) => (dateLabel: labels[e.key]!, items: e.value))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final emerald = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;
    final activeCount = widget.orders
        .where((o) => !o.status.toUpperCase().contains('DELIVERED'))
        .length;
    final deliveredCount = widget.orders.length - activeCount;
    final totalSpent = widget.orders.fold<double>(
      0,
      (sum, o) => sum + o.totalAmount,
    );

    final visibleOrders = _sortedFilteredOrders;
    final groupedByDate = _groupByDate(visibleOrders);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
      children: [
        // Modern Header
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Orders & Escrow',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: AppColors.inkPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Organized by order date • Tap ⋮ for receipt & details',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.inkMuted(context),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.brandPrimary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: AppColors.brandPrimaryLight.withValues(alpha: 0.35),
                ),
              ),
              child: Text(
                '${widget.orders.length} orders',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // 3 Compact Summary Stat Cards
        Row(
          children: [
            Expanded(
              child: _OrderStatBox(
                label: 'Active',
                value: '$activeCount',
                icon: Icons.local_shipping_outlined,
                color: AppColors.brandSecondary,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _OrderStatBox(
                label: 'Delivered',
                value: '$deliveredCount',
                icon: Icons.check_circle_outline_rounded,
                color: emerald,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _OrderStatBox(
                label: 'Total',
                value: formatEtb(totalSpent),
                icon: Icons.receipt_long_outlined,
                color: accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Filter Chips
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final f = _filters[idx];
              final selected = f.id == _selectedFilter;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilter = f.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    gradient: selected ? AppColors.primaryCtaGradient : null,
                    color: selected ? null : AppColors.surfaceBg(context),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: selected
                          ? Colors.transparent
                          : AppColors.adaptiveBorderSubtle(context),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      f.label,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: selected
                            ? Colors.white
                            : AppColors.inkSecondary(context),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        if (groupedByDate.isEmpty)
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: AppColors.surfaceBg(context),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 32,
                  color: AppColors.inkMuted(context),
                ),
                const SizedBox(height: 10),
                Text(
                  'No orders found',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkPrimary(context),
                  ),
                ),
              ],
            ),
          )
        else
          ...groupedByDate.map(
            (group) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Calendar Date Group Header
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 13.5,
                        color: accent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        group.dateLabel,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.inkPrimary(context),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.adaptiveGlass(context),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: AppColors.adaptiveBorderSubtle(context),
                          ),
                        ),
                        child: Text(
                          '${group.items.length}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ...group.items.map(
                  (ord) => _ModernOrderCard(
                    order: ord,
                    onViewReceipt: () => widget.onViewReceipt(ord),
                    onDownloadPdf: () => widget.onDownloadPdf(ord),
                    onViewDetail: () => widget.onViewDetail(ord),
                    onDeleteOrder: () => widget.onDeleteOrder(ord),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _OrderStatBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _OrderStatBox({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(height: 5),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: AppColors.inkPrimary(context),
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.inkMuted(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModernOrderCard extends StatelessWidget {
  final CustomerOrderRecord order;
  final VoidCallback onViewReceipt;
  final VoidCallback onDownloadPdf;
  final VoidCallback onViewDetail;
  final VoidCallback onDeleteOrder;

  const _ModernOrderCard({
    required this.order,
    required this.onViewReceipt,
    required this.onDownloadPdf,
    required this.onViewDetail,
    required this.onDeleteOrder,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final dangerColor = isDark ? AppColors.errorLight : AppColors.error;
    final leadItem = order.items.isNotEmpty ? order.items.first : null;
    final stage = order.trackingStage;

    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Material(
        color: AppColors.surfaceBg(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.adaptiveBorderSubtle(context)),
        ),
        elevation: isDark ? 0 : 1,
        shadowColor: Colors.black.withValues(alpha: 0.05),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onViewDetail,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Order Badge + ID/Time + Status Pill + RIGHT 3-Dot Dropdown
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: order.statusColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        stage >= 3
                            ? Icons.verified_rounded
                            : Icons.local_shipping_outlined,
                        size: 18,
                        color: order.statusColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.number,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.inkPrimary(context),
                            ),
                          ),
                          Text(
                            '${order.formattedDateOnly} • ${order.formattedTimeOnly}',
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
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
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
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: order.statusColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    PopupMenuButton<String>(
                      tooltip: 'Order actions',
                      position: PopupMenuPosition.under,
                      offset: const Offset(0, 6),
                      elevation: 10,
                      color: AppColors.cardBg(context),
                      surfaceTintColor: Colors.transparent,
                      menuPadding: const EdgeInsets.symmetric(vertical: 6),
                      constraints: const BoxConstraints(minWidth: 196),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: AppColors.adaptiveBorder(context),
                        ),
                      ),
                      onSelected: (value) {
                        switch (value) {
                          case 'receipt':
                            onViewReceipt();
                          case 'download':
                            onDownloadPdf();
                          case 'detail':
                            onViewDetail();
                          case 'delete':
                            onDeleteOrder();
                        }
                      },
                      itemBuilder: (ctx) => [
                        PopupMenuItem<String>(
                          value: 'receipt',
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: _OrderDropdownRow(
                            icon: Icons.receipt_long_rounded,
                            label: 'Receipt',
                            iconColor: accent,
                          ),
                        ),
                        const PopupMenuItem<String>(
                          value: 'download',
                          height: 44,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: _OrderDropdownRow(
                            icon: Icons.download_rounded,
                            label: 'Download Receipt',
                            iconColor: AppColors.brandRetail,
                          ),
                        ),
                        const PopupMenuItem<String>(
                          value: 'detail',
                          height: 44,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: _OrderDropdownRow(
                            icon: Icons.visibility_outlined,
                            label: 'View Detail',
                            iconColor: AppColors.brandSecondary,
                          ),
                        ),
                        const PopupMenuDivider(height: 8),
                        PopupMenuItem<String>(
                          value: 'delete',
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: _OrderDropdownRow(
                            icon: Icons.delete_outline_rounded,
                            label: 'Delete',
                            iconColor: dangerColor,
                            isDanger: true,
                          ),
                        ),
                      ],
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.adaptiveGlass(context),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.adaptiveBorderSubtle(context),
                          ),
                        ),
                        child: Icon(
                          Icons.more_vert_rounded,
                          size: 17,
                          color: AppColors.inkPrimary(context),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 4-Stage Visual Delivery Stepper
                _OrderTrackingStepper(
                  activeStage: stage,
                  accentColor: order.statusColor,
                ),
                const SizedBox(height: 12),

                // Product Thumbnail & Title Preview
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (leadItem != null)
                      Container(
                        width: 52,
                        height: 52,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.adaptiveBorderSubtle(context),
                          ),
                        ),
                        child: ProductPhotoView(imageUrl: leadItem.imageUrl),
                      ),
                    if (leadItem != null) const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.inkPrimary(context),
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${order.paymentMethod} • ${order.deliveryAddress}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              color: AppColors.inkMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Amount + Escrow & OTP Strip
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.adaptiveGlass(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.adaptiveBorderSubtle(context),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          formatEtb(order.totalAmount),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Wrap(
                          alignment: WrapAlignment.end,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceBg(context),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: AppColors.adaptiveBorder(context),
                                ),
                              ),
                              child: Text(
                                order.escrowStatus,
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.inkMuted(context),
                                ),
                              ),
                            ),
                            Text(
                              order.otp,
                              style: TextStyle(
                                fontSize: 11,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderTrackingStepper extends StatelessWidget {
  final int activeStage;
  final Color accentColor;

  const _OrderTrackingStepper({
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
              width: 14,
              height: 14,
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

class _OrderDropdownRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final bool isDanger;

  const _OrderDropdownRow({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 15.5, color: iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isDanger ? FontWeight.w700 : FontWeight.w600,
              color: isDanger ? iconColor : AppColors.inkPrimary(context),
            ),
          ),
        ),
      ],
    );
  }
}
