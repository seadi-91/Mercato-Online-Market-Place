import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/product_card.dart';

/// Complete delivery details payload returned when a customer confirms Checkout.
typedef CheckoutConfirmationResult = ({
  String recipientName,
  String phoneNumber,
  String city,
  String subCityZone,
  String streetWoreda,
  String landmarkHouse,
  String addressType,
  String deliverySpeed,
  String timeWindow,
  String paymentMethod,
  String deliveryNotes,
  double finalTotal,
});

/// Dedicated full-screen Checkout Page collecting all Ethiopian delivery,
/// scheduling, contact, and Escrow payment information.
class CustomerCheckoutScreen extends StatefulWidget {
  final List<({MobileProductItem product, int qty})> cartEntries;
  final String customerEmail;
  final String initialZone;
  final List<String> deliveryZones;
  final String initialPaymentMethod;
  final String? appliedPromoCode;
  final double initialSubtotal;
  final double promoDiscount;
  final double initialDeliveryFee;
  final ValueChanged<CheckoutConfirmationResult> onConfirmOrder;

  const CustomerCheckoutScreen({
    super.key,
    required this.cartEntries,
    required this.customerEmail,
    required this.initialZone,
    required this.deliveryZones,
    required this.initialPaymentMethod,
    required this.appliedPromoCode,
    required this.initialSubtotal,
    required this.promoDiscount,
    required this.initialDeliveryFee,
    required this.onConfirmOrder,
  });

  @override
  State<CustomerCheckoutScreen> createState() => _CustomerCheckoutScreenState();
}

class _CustomerCheckoutScreenState extends State<CustomerCheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _streetController;
  late final TextEditingController _landmarkController;
  late final TextEditingController _notesController;

  late String _selectedCity;
  late String _selectedZone;
  late String _selectedPaymentMethod;
  String _addressType = 'Home';
  String _deliverySpeed = 'STANDARD';
  String _timeWindow = 'Afternoon (12PM-5PM)';

  static const List<String> _cities = [
    'Addis Ababa',
    'Adama',
    'Hawassa',
    'Bahir Dar',
    'Dire Dawa',
    'Mekelle',
  ];

  static const List<String> _addressTypes = ['Home', 'Office', 'Pickup Hub'];

  static const List<String> _timeWindows = [
    'Morning (9AM-12PM)',
    'Afternoon (12PM-5PM)',
    'Evening (5PM-8PM)',
  ];

  static const List<({String id, String label, IconData icon})>
  _checkoutGateways = [
    (id: 'TELEBIRR', label: 'Telebirr', icon: Icons.phone_android_rounded),
    (id: 'CHAPA', label: 'Chapa', icon: Icons.credit_card_rounded),
    (id: 'CBE', label: 'CBE Birr', icon: Icons.account_balance_rounded),
    (id: 'COD', label: 'Cash on Delivery', icon: Icons.payments_outlined),
  ];

  @override
  void initState() {
    super.initState();
    final prefix = widget.customerEmail.split('@').first.trim();
    final defaultName = prefix.isNotEmpty
        ? '${prefix[0].toUpperCase()}${prefix.substring(1)}'
        : 'MercatoX Customer';

    _nameController = TextEditingController(text: defaultName);
    _phoneController = TextEditingController(text: '+251 911 234 567');
    _emailController = TextEditingController(text: widget.customerEmail);
    _streetController = TextEditingController();
    _landmarkController = TextEditingController();
    _notesController = TextEditingController();

    _selectedCity = _cities.first;
    _selectedZone = widget.initialZone;
    _selectedPaymentMethod = widget.initialPaymentMethod;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _streetController.dispose();
    _landmarkController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double get _deliveryFee {
    if (_deliverySpeed == 'EXPRESS') {
      return widget.initialDeliveryFee == 0 ? 140.0 : 320.0;
    }
    return widget.initialDeliveryFee;
  }

  double get _finalTotal =>
      (widget.initialSubtotal - widget.promoDiscount + _deliveryFee).clamp(
        0.0,
        double.infinity,
      );

  void _submitOrder() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all required delivery fields.'),
        ),
      );
      return;
    }

    widget.onConfirmOrder((
      recipientName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      city: _selectedCity,
      subCityZone: _selectedZone,
      streetWoreda: _streetController.text.trim(),
      landmarkHouse: _landmarkController.text.trim(),
      addressType: _addressType,
      deliverySpeed: _deliverySpeed,
      timeWindow: _timeWindow,
      paymentMethod: _selectedPaymentMethod,
      deliveryNotes: _notesController.text.trim(),
      finalTotal: _finalTotal,
    ));
    Navigator.of(context).pop();
  }

  InputDecoration _fieldDecoration(
    BuildContext context, {
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(fontSize: 12, color: AppColors.inkMuted(context)),
      hintStyle: TextStyle(fontSize: 12, color: AppColors.inkSubtle(context)),
      prefixIcon: Icon(icon, size: 17, color: AppColors.accentText(context)),
      filled: true,
      fillColor: AppColors.scaffoldBg(context),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.adaptiveBorder(context)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.accentText(context), width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 1.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accentText(context);
    final isDark = AppColors.isDark(context);
    final retailColor = isDark
        ? AppColors.brandRetailLight
        : AppColors.brandRetailHover;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg(context),
      appBar: AppBar(
        backgroundColor: AppColors.cardBg(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: AppColors.inkPrimary(context),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery & Checkout',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: AppColors.inkPrimary(context),
              ),
            ),
            Text(
              '100% MercatoX Escrow Protected',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: retailColor,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                children: [
                  // 1. Recipient Contact Information
                  _CheckoutSectionCard(
                    step: '1',
                    title: 'Recipient Contact Details',
                    subtitle: 'Courier calls this number & sends Escrow SMS OTP',
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Full Name *',
                            hint: 'e.g. Abebe Kebede',
                            icon: Icons.person_outline_rounded,
                          ),
                          validator: (v) => (v == null || v.trim().length < 2)
                              ? 'Enter recipient full name'
                              : null,
                        ),
                        const SizedBox(height: 11),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Phone Number (For OTP & Courier) *',
                            hint: '+251 911 234 567',
                            icon: Icons.phone_outlined,
                          ),
                          validator: (v) {
                            final digits = (v ?? '').replaceAll(
                              RegExp(r'[^0-9]'),
                              '',
                            );
                            if (digits.length < 9) {
                              return 'Enter valid Ethiopian phone number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 11),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Email Address (Receipt)',
                            hint: 'customer@gmail.com',
                            icon: Icons.email_outlined,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 2. Full Delivery Address
                  _CheckoutSectionCard(
                    step: '2',
                    title: 'Delivery Address',
                    subtitle: 'Exact location for Addis Ababa or regional courier',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Address Type',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _addressTypes.map((type) {
                            final active = _addressType == type;
                            return GestureDetector(
                              onTap: () => setState(() => _addressType = type),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.brandPrimary.withValues(
                                          alpha: 0.16,
                                        )
                                      : AppColors.scaffoldBg(context),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: active
                                        ? accent
                                        : AppColors.adaptiveBorder(context),
                                  ),
                                ),
                                child: Text(
                                  type,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: active
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: active
                                        ? AppColors.inkPrimary(context)
                                        : AppColors.inkSecondary(context),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedCity,
                          isExpanded: true,
                          dropdownColor: AppColors.cardBg(context),
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'City / Region *',
                            hint: 'Select city',
                            icon: Icons.location_city_rounded,
                          ),
                          items: _cities
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _selectedCity = v);
                          },
                        ),
                        const SizedBox(height: 11),
                        DropdownButtonFormField<String>(
                          initialValue:
                              widget.deliveryZones.contains(_selectedZone)
                              ? _selectedZone
                              : widget.deliveryZones.first,
                          isExpanded: true,
                          dropdownColor: AppColors.cardBg(context),
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Sub-City / Delivery Hub *',
                            hint: 'Select zone',
                            icon: Icons.location_on_outlined,
                          ),
                          items: widget.deliveryZones
                              .map(
                                (z) => DropdownMenuItem(
                                  value: z,
                                  child: Text(
                                    z,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _selectedZone = v);
                          },
                        ),
                        const SizedBox(height: 11),
                        TextFormField(
                          controller: _streetController,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Woreda / Kebele / Street Name *',
                            hint: 'e.g. Woreda 03, Cameroon St.',
                            icon: Icons.signpost_outlined,
                          ),
                          validator: (v) => (v == null || v.trim().length < 2)
                              ? 'Enter street, woreda, or kebele'
                              : null,
                        ),
                        const SizedBox(height: 11),
                        TextFormField(
                          controller: _landmarkController,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'House No. / Building / Landmark *',
                            hint: 'e.g. House #204, near Edna Mall',
                            icon: Icons.home_work_outlined,
                          ),
                          validator: (v) => (v == null || v.trim().length < 2)
                              ? 'Enter house number or nearby landmark'
                              : null,
                        ),
                        const SizedBox(height: 11),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.inkPrimary(context),
                          ),
                          decoration: _fieldDecoration(
                            context,
                            label: 'Delivery Notes for Courier (Optional)',
                            hint: 'e.g. Call when arriving at the main gate',
                            icon: Icons.notes_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 3. Delivery Speed & Time Window
                  _CheckoutSectionCard(
                    step: '3',
                    title: 'Delivery Speed & Schedule',
                    subtitle: 'Choose courier speed and preferred arrival time',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DeliverySpeedTile(
                          title: 'Standard Scheduled (Next Day)',
                          subtitle: 'Tracked courier with SMS OTP check',
                          priceLabel: widget.initialDeliveryFee == 0
                              ? 'Free'
                              : formatEtb(widget.initialDeliveryFee),
                          selected: _deliverySpeed == 'STANDARD',
                          onTap: () =>
                              setState(() => _deliverySpeed = 'STANDARD'),
                        ),
                        const SizedBox(height: 8),
                        _DeliverySpeedTile(
                          title: 'Express Same-Day (2–4 Hours)',
                          subtitle: 'Priority Addis dispatch straight to gate',
                          priceLabel: formatEtb(
                            widget.initialDeliveryFee == 0 ? 140 : 320,
                          ),
                          selected: _deliverySpeed == 'EXPRESS',
                          onTap: () =>
                              setState(() => _deliverySpeed = 'EXPRESS'),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Preferred Time Window',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.inkMuted(context),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Wrap(
                          spacing: 7,
                          runSpacing: 7,
                          children: _timeWindows.map((win) {
                            final active = _timeWindow == win;
                            return GestureDetector(
                              onTap: () => setState(() => _timeWindow = win),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.brandSecondary.withValues(
                                          alpha: 0.14,
                                        )
                                      : AppColors.scaffoldBg(context),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: active
                                        ? accent
                                        : AppColors.adaptiveBorder(context),
                                  ),
                                ),
                                child: Text(
                                  win,
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: active
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: active
                                        ? AppColors.inkPrimary(context)
                                        : AppColors.inkSecondary(context),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 4. Payment Method & Itemized Summary
                  _CheckoutSectionCard(
                    step: '4',
                    title: 'Payment & Final Summary',
                    subtitle: 'Funds stay locked in Escrow until delivery OTP',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _checkoutGateways.map((gw) {
                            final active = _selectedPaymentMethod == gw.id;
                            return GestureDetector(
                              onTap: () => setState(
                                () => _selectedPaymentMethod = gw.id,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.brandPrimary.withValues(
                                          alpha: 0.16,
                                        )
                                      : AppColors.scaffoldBg(context),
                                  borderRadius: BorderRadius.circular(11),
                                  border: Border.all(
                                    color: active
                                        ? accent
                                        : AppColors.adaptiveBorder(context),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      gw.icon,
                                      size: 15,
                                      color: active
                                          ? accent
                                          : AppColors.inkMuted(context),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      gw.label,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: active
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: active
                                            ? AppColors.inkPrimary(context)
                                            : AppColors.inkSecondary(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            height: 1,
                            color: AppColors.adaptiveBorderSubtle(context),
                          ),
                        ),
                        ...widget.cartEntries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 7),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${entry.qty}x ${entry.product.name}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.inkSecondary(context),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  formatEtb(entry.product.price * entry.qty),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.inkPrimary(context),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 4),
                        _CheckoutAmountRow(
                          label: 'Subtotal',
                          value: formatEtb(widget.initialSubtotal),
                        ),
                        if (widget.promoDiscount > 0) ...[
                          const SizedBox(height: 5),
                          _CheckoutAmountRow(
                            label: 'Promo (${widget.appliedPromoCode ?? ''})',
                            value: '-${formatEtb(widget.promoDiscount)}',
                            valueColor: retailColor,
                          ),
                        ],
                        const SizedBox(height: 5),
                        _CheckoutAmountRow(
                          label: 'Delivery ($_deliverySpeed)',
                          value: _deliveryFee == 0
                              ? 'Free'
                              : formatEtb(_deliveryFee),
                          valueColor: _deliveryFee == 0 ? retailColor : null,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Divider(
                            height: 1,
                            color: AppColors.adaptiveBorder(context),
                          ),
                        ),
                        _CheckoutAmountRow(
                          label: 'Total Payable',
                          value: formatEtb(_finalTotal),
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Sticky Place Escrow Order Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: BoxDecoration(
              color: AppColors.cardBg(context),
              border: Border(
                top: BorderSide(color: AppColors.adaptiveBorder(context)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.42 : 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: PrimaryButton(
                label: 'Confirm Order • ${formatEtb(_finalTotal)}',
                leadingIcon: Icons.verified_user_outlined,
                trailingIcon: Icons.arrow_forward_rounded,
                onPressed: _submitOrder,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutSectionCard extends StatelessWidget {
  final String step;
  final String title;
  final String subtitle;
  final Widget child;

  const _CheckoutSectionCard({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.surfaceBg(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.adaptiveBorderSubtle(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryCtaGradient,
                ),
                alignment: Alignment.center,
                child: Text(
                  step,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.inkPrimary(context),
                      ),
                    ),
                    Text(
                      subtitle,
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
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _DeliverySpeedTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String priceLabel;
  final bool selected;
  final VoidCallback onTap;

  const _DeliverySpeedTile({
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accentText(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brandPrimary.withValues(alpha: 0.14)
              : AppColors.scaffoldBg(context),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: selected ? accent : AppColors.adaptiveBorder(context),
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              size: 18,
              color: selected ? accent : AppColors.inkMuted(context),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkPrimary(context),
                    ),
                  ),
                  Text(
                    subtitle,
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
            const SizedBox(width: 8),
            Text(
              priceLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: priceLabel == 'Free'
                    ? (AppColors.isDark(context)
                          ? AppColors.brandRetailLight
                          : AppColors.brandRetailHover)
                    : accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutAmountRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _CheckoutAmountRow({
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
              fontSize: isBold ? 14 : 12,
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
            fontSize: isBold ? 16 : 12.5,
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
