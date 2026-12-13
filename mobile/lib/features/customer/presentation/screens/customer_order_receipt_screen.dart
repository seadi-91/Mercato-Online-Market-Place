import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/cards/product_card.dart';
import '../models/customer_order_record.dart';
import '../utils/order_receipt_pdf_service.dart';

/// Official Digital Order Receipt viewer with print preview (A4 & 80mm Thermal)
/// and real PDF generation/download.
class CustomerOrderReceiptScreen extends StatefulWidget {
  final CustomerOrderRecord order;
  final String customerEmail;
  final bool openPrintSheetOnStart;

  const CustomerOrderReceiptScreen({
    super.key,
    required this.order,
    required this.customerEmail,
    this.openPrintSheetOnStart = false,
  });

  @override
  State<CustomerOrderReceiptScreen> createState() =>
      _CustomerOrderReceiptScreenState();
}

class _CustomerOrderReceiptScreenState
    extends State<CustomerOrderReceiptScreen> {
  bool _isExporting = false;
  bool _thermal80mm = false;
  String? _lastPdfStatus;

  @override
  void initState() {
    super.initState();
    if (widget.openPrintSheetOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showPrintOptionsSheet();
      });
    }
  }

  void _showToast(String message, {Color iconColor = AppColors.brandRetail}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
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

  Future<void> _downloadPdf({bool? thermal}) async {
    if (_isExporting) return;
    final useThermal = thermal ?? _thermal80mm;
    setState(() => _isExporting = true);
    try {
      final result = await OrderReceiptPdfService.downloadReceiptPdf(
        widget.order,
        customerEmail: widget.customerEmail,
        thermal80mm: useThermal,
      );
      if (!mounted) return;
      final kb = (result.bytes.length / 1024).toStringAsFixed(1);
      setState(() {
        _lastPdfStatus = 'PDF ready: ${result.fileName} ($kb KB)';
      });
      _showToast('Downloaded ${result.fileName} ($kb KB)');
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _printPdf({bool? thermal}) async {
    if (_isExporting) return;
    final useThermal = thermal ?? _thermal80mm;
    setState(() => _isExporting = true);
    try {
      final result = await OrderReceiptPdfService.printReceiptPdf(
        widget.order,
        customerEmail: widget.customerEmail,
        thermal80mm: useThermal,
      );
      if (!mounted) return;
      final modeLabel = useThermal ? '80mm Thermal' : 'A4 Invoice';
      setState(() {
        _lastPdfStatus = 'Sent to print ($modeLabel): ${result.fileName}';
      });
      _showToast('Print job prepared ($modeLabel • ${result.fileName})');
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  void _showPrintOptionsSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBg(context),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final accent = AppColors.accentText(ctx);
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
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppColors.brandPrimary.withValues(
                              alpha: 0.14,
                            ),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.print_rounded,
                            size: 19,
                            color: accent,
                          ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Print Order Receipt',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.inkPrimary(ctx),
                                ),
                              ),
                              Text(
                                'Order ${widget.order.number} • ${formatEtb(widget.order.totalAmount)}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.inkMuted(ctx),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Select Print Format',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkSecondary(ctx),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _PaperFormatChip(
                            title: 'A4 Invoice',
                            subtitle: 'Full tax & escrow sheet',
                            icon: Icons.description_outlined,
                            selected: !_thermal80mm,
                            onTap: () {
                              setState(() => _thermal80mm = false);
                              setModalState(() {});
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _PaperFormatChip(
                            title: '80mm Thermal',
                            subtitle: 'POS courier slip',
                            icon: Icons.receipt_outlined,
                            selected: _thermal80mm,
                            onTap: () {
                              setState(() => _thermal80mm = true);
                              setModalState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              _downloadPdf(thermal: _thermal80mm);
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 46),
                              side: BorderSide(
                                color: accent.withValues(alpha: 0.45),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              foregroundColor: accent,
                            ),
                            icon: const Icon(
                              Icons.picture_as_pdf_rounded,
                              size: 17,
                            ),
                            label: const Text(
                              'Save PDF',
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
                                onTap: () {
                                  Navigator.of(ctx).pop();
                                  _printPdf(thermal: _thermal80mm);
                                },
                                child: const SizedBox(
                                  height: 46,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.print_rounded,
                                        size: 17,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 7),
                                      Text(
                                        'Print Now',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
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
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ord = widget.order;
    final isDark = AppColors.isDark(context);
    final accent = AppColors.accentText(context);
    final emerald = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;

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
        title: Text(
          'Order Receipt',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: AppColors.inkPrimary(context),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Print Receipt',
            onPressed: _isExporting ? null : _showPrintOptionsSheet,
            icon: Icon(
              Icons.print_rounded,
              size: 20,
              color: AppColors.inkPrimary(context),
            ),
          ),
          IconButton(
            tooltip: 'Download PDF',
            onPressed: _isExporting ? null : () => _downloadPdf(),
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
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_lastPdfStatus != null) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.brandRetail.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.brandRetail.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 17,
                        color: emerald,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _lastPdfStatus!,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkPrimary(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Main Digital Receipt Card
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceBg(context),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: AppColors.adaptiveBorderSubtle(context),
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Receipt Header Banner
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1E1B4B),
                            Color(0xFF0D121F),
                            Color(0xFF0E7490),
                          ],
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
                                  gradient: AppColors.brandLogoGradient,
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'M',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 11),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'MERCATOX ETHIOPIA',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                        color: AppColors.brandSecondarySoft,
                                      ),
                                    ),
                                    Text(
                                      'Official Digital Tax & Escrow Receipt',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'TOTAL PAID',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.9,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      formatEtb(ord.totalAmount),
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: ord.statusColor.withValues(
                                    alpha: 0.22,
                                  ),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: ord.statusColor.withValues(
                                      alpha: 0.60,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  ord.status,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: ord.statusColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Receipt Reference & Customer Metadata
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _ReceiptKeyValue(
                            label: 'Receipt No.',
                            value: 'RCP-${ord.number}',
                            bold: true,
                          ),
                          _ReceiptKeyValue(
                            label: 'Order Number',
                            value: ord.number,
                          ),
                          _ReceiptKeyValue(
                            label: 'Date & Time',
                            value: ord.orderDate,
                          ),
                          _ReceiptKeyValue(
                            label: 'Customer',
                            value: '${ord.recipientName} (${widget.customerEmail})',
                          ),
                          _ReceiptKeyValue(
                            label: 'Phone',
                            value: ord.recipientPhone,
                          ),
                          _ReceiptKeyValue(
                            label: 'Delivery To',
                            value: ord.deliveryAddress,
                          ),
                          _ReceiptKeyValue(
                            label: 'Payment',
                            value: ord.paymentMethod,
                          ),
                          _ReceiptKeyValue(
                            label: 'Escrow & OTP',
                            value: '${ord.escrowStatus} • ${ord.otp}',
                            valueColor: emerald,
                            bold: true,
                          ),
                        ],
                      ),
                    ),

                    // Perforated Divider
                    const _DashedReceiptDivider(),

                    // Itemized Products
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ITEMIZED BREAKDOWN (${ord.items.length})',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: AppColors.inkSubtle(context),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ...ord.items.map(
                            (it) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: AppColors.brandPrimary.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '${it.qty}x',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        color: accent,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          it.name,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.inkPrimary(
                                              context,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${it.shopName} • ${formatEtb(it.unitPrice)} each',
                                          style: TextStyle(
                                            fontSize: 10.5,
                                            color: AppColors.inkMuted(context),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    formatEtb(it.lineTotal),
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.inkPrimary(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const _DashedReceiptDivider(),

                    // Totals Summary
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _ReceiptKeyValue(
                            label: 'Subtotal',
                            value: formatEtb(ord.subtotal),
                          ),
                          _ReceiptKeyValue(
                            label: 'Delivery Fee',
                            value: ord.deliveryFee == 0
                                ? 'FREE'
                                : formatEtb(ord.deliveryFee),
                            valueColor: ord.deliveryFee == 0 ? emerald : null,
                          ),
                          if (ord.discount > 0)
                            _ReceiptKeyValue(
                              label: 'Promo Discount',
                              value: '-${formatEtb(ord.discount)}',
                              valueColor: emerald,
                            ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Grand Total',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.inkPrimary(context),
                                  ),
                                ),
                              ),
                              Text(
                                formatEtb(ord.totalAmount),
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: accent,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: AppColors.brandRetail.withValues(
                                alpha: 0.09,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppColors.brandRetail.withValues(
                                  alpha: 0.28,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.verified_user_outlined,
                                  size: 17,
                                  color: emerald,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Escrow Verified • Funds are protected until delivery OTP is confirmed.',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: AppColors.inkSecondary(context),
                                    ),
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
                  onPressed: _isExporting ? null : _showPrintOptionsSheet,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 46),
                    side: BorderSide(color: accent.withValues(alpha: 0.45)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    foregroundColor: accent,
                  ),
                  icon: const Icon(Icons.print_rounded, size: 17),
                  label: const Text(
                    'Print Receipt',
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
                      onTap: _isExporting ? null : () => _downloadPdf(),
                      child: SizedBox(
                        height: 46,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_isExporting)
                              const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            else
                              const Icon(
                                Icons.download_rounded,
                                size: 17,
                                color: Colors.white,
                              ),
                            const SizedBox(width: 6),
                            const Flexible(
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

class _ReceiptKeyValue extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const _ReceiptKeyValue({
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                fontSize: 11.5,
                fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                color: valueColor ?? AppColors.inkPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedReceiptDivider extends StatelessWidget {
  const _DashedReceiptDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final count = (constraints.maxWidth / 9).floor().clamp(8, 80);
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              count,
              (_) => Container(
                width: 4.5,
                height: 1.2,
                color: AppColors.adaptiveBorder(context),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PaperFormatChip extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _PaperFormatChip({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accentText(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brandPrimary.withValues(alpha: 0.14)
              : AppColors.surfaceBg(context),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: selected
                ? accent
                : AppColors.adaptiveBorderSubtle(context),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? accent : AppColors.inkMuted(context),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.inkPrimary(context),
              ),
            ),
            const SizedBox(height: 1),
            Text(
              subtitle,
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
    );
  }
}
