import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/input_validators.dart';
import '../../../../shared/enums/user_role.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/inputs/custom_text_field.dart';
import '../widgets/auth_shell.dart';
import '../widgets/auth_social_buttons.dart';
import '../widgets/password_strength_meter.dart';
import '../widgets/role_selection_card.dart';
import '../widgets/supplier_stepper_header.dart';

/// MercatoX Mobile Register Screen (UI Only) faithfully mirroring the website's
/// `app/(auth)/register/page.tsx`:
/// - Step 1: Social Sign-up + 3 Role Cards (Customer / Seller / Supplier) + Courier Notice
/// - Step 2: Role-specific registration forms (Customer, Seller KYC, and 4-step Supplier flow)
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Constants matching website dropdown lists
  static const List<String> _marketZones = [
    'Merkato Wholesale Center',
    'Bole Medhanialem Commercial',
    'Piassa City Center',
    'Megenagna Trade Zone',
    'Mexico Industrial District',
    'Addis Ketema Market',
    'Sarbet Commercial Area',
    'CMC & Ayat Hub',
  ];

  static const List<String> _subCities = [
    'Addis Ketema',
    'Bole',
    'Kirkos',
    'Yeka',
    'Arada',
    'Nifas Silk-Lafto',
    'Lideta',
    'Gullele',
    'Kolfe Keranio',
    'Akaky Kaliti',
  ];

  static const List<String> _businessCategories = [
    'Wholesaler / Importer',
    'Retail Store / Boutique',
    'Manufacturer / Local Producer',
    'Electronics & Appliances',
    'Textiles & Garments',
    'Spices & Agricultural Products',
  ];

  static const List<String> _supplierCategories = [
    'Primary Bulk Importer',
    'Factory Manufacturer & Industrialist',
    'Agricultural Producer & Aggregator',
    'Wholesale Master Distributor',
    'Construction & Hardware Supplier',
    'Textile, Fabric & Apparel Mill',
    'Raw Materials & Chemicals',
  ];

  static const List<String> _warehouseZones = [
    'Kality Industrial Logistics Hub',
    'Bole Lemi Industrial Park',
    'Merkato Wholesale Central Depot',
    'Dukem / Eastern Industry Park',
    'Akaki Bulk Warehouse Zone',
    'Gelan Freight & Dry Port Hub',
    'Addis Ketema Master Depots',
  ];

  static const List<String> _supplyCapacities = [
    'Container Loads (FCL / LCL)',
    'Full Truck Loads (10+ Quintals)',
    'Commercial Pallet Batches (500+ pcs)',
    'Bulk Cartons (100 - 500 pcs)',
    'Flexible Wholesale Orders (20+ pcs)',
  ];

  // Flow State
  int _step = 1; // 1 = Role Selection, 2 = Form
  UserRole _selectedRole = UserRole.customer;
  int _supplierStep = 1; // 1..4
  bool _supplierSubmittedPreview = false;

  // Common Controllers
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Seller Controllers & Selections
  final _nationalIdController = TextEditingController();
  final _shopNameController = TextEditingController();
  final _tradeLicenseController = TextEditingController();
  final _tinController = TextEditingController();
  final _specificLocationController = TextEditingController();
  String _businessCategory = _businessCategories.first;
  String _marketZone = _marketZones.first;
  String _subCity = _subCities.first;

  // Supplier Controllers & Selections
  final _nationalIdSupplierController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _tradeLicenseSupplierController = TextEditingController();
  final _tinSupplierController = TextEditingController();
  final _warehouseAddressController = TextEditingController();
  String _supplierCategory = _supplierCategories.first;
  String _warehouseZone = _warehouseZones.first;
  String _supplyCapacity = _supplyCapacities.first;

  // Supplier Document Upload UI State (simulated filename when tapped)
  String? _businessLicenseFile;
  String? _tinCertificateFile;
  String? _commercialRegFile;
  String? _ownerIdFile;

  // UI Toggles & Errors
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreedToTerms = true;
  final Map<String, String> _errors = {};

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nationalIdController.dispose();
    _shopNameController.dispose();
    _tradeLicenseController.dispose();
    _tinController.dispose();
    _specificLocationController.dispose();
    _nationalIdSupplierController.dispose();
    _companyNameController.dispose();
    _tradeLicenseSupplierController.dispose();
    _tinSupplierController.dispose();
    _warehouseAddressController.dispose();
    super.dispose();
  }

  String get _fullPhone =>
      InputValidators.normalizeEthiopianPhone(_phoneController.text);

  bool get _isPhoneValid => InputValidators.isValidEthiopianPhone(_fullPhone);

  void _navigateToLogin() {
    Navigator.of(context).pushReplacementNamed(RouteNames.login);
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.check_circle_outline,
              size: 18,
              color: isError ? AppColors.errorLight : AppColors.brandRetailLight,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(msg)),
          ],
        ),
      ),
    );
  }

  void _clearError(String key) {
    if (_errors.containsKey(key)) {
      setState(() => _errors.remove(key));
    }
  }

  // Supplier step validations (UI-only)
  bool _validateSupplierStep1() {
    final errs = <String, String>{};
    if (_fullNameController.text.trim().isEmpty) {
      errs['fullName'] = 'Full Legal Name is required';
    }
    if (_phoneController.text.trim().isEmpty) {
      errs['phone'] = 'Ethiopian mobile number is required';
    } else if (!_isPhoneValid) {
      errs['phone'] = 'Must match +251 9... / 09... or 07...';
    }
    final email = _emailController.text.trim();
    if (email.isNotEmpty && !InputValidators.isValidEmail(email)) {
      errs['email'] = 'Invalid corporate email format';
    }
    if (_nationalIdSupplierController.text.trim().isEmpty) {
      errs['nationalIdSupplier'] = 'Representative Fayda ID is required';
    }

    setState(() {
      _errors
        ..remove('fullName')
        ..remove('phone')
        ..remove('email')
        ..remove('nationalIdSupplier')
        ..addAll(errs);
    });
    return errs.isEmpty;
  }

  bool _validateSupplierStep2() {
    final errs = <String, String>{};
    if (_companyNameController.text.trim().isEmpty) {
      errs['companyName'] = 'Enterprise legal name is required';
    }
    if (_tradeLicenseSupplierController.text.trim().isEmpty) {
      errs['tradeLicenseSupplier'] = 'Trade / Import License is required';
    }
    final tin = _tinSupplierController.text.trim();
    if (tin.isEmpty) {
      errs['tinSupplier'] = 'TIN Number is required';
    } else if (!InputValidators.isValidTin(tin)) {
      errs['tinSupplier'] = 'TIN Number must be 10 digits';
    }
    if (_warehouseAddressController.text.trim().isEmpty) {
      errs['warehouseAddress'] = 'Depot facility address is required';
    }

    setState(() {
      _errors
        ..remove('companyName')
        ..remove('tradeLicenseSupplier')
        ..remove('tinSupplier')
        ..remove('warehouseAddress')
        ..addAll(errs);
    });
    return errs.isEmpty;
  }

  bool _validateSupplierStep3() {
    final errs = <String, String>{};
    if (_businessLicenseFile == null) {
      errs['businessLicenseDoc'] = 'Trade / Business License is required';
    }
    if (_tinCertificateFile == null) {
      errs['tinCertificateDoc'] = 'TIN / VAT Certificate is required';
    }
    if (_commercialRegFile == null) {
      errs['commercialRegDoc'] = 'Commercial Registration (MOTRI) is required';
    }

    setState(() {
      _errors
        ..remove('businessLicenseDoc')
        ..remove('tinCertificateDoc')
        ..remove('commercialRegDoc')
        ..addAll(errs);
    });
    return errs.isEmpty;
  }

  bool _validatePasswordAndTerms() {
    final errs = <String, String>{};
    final pw = _passwordController.text;
    final cpw = _confirmPasswordController.text;

    if (pw.isEmpty) {
      errs['password'] = 'Password is required';
    } else if (pw.length < 8) {
      errs['password'] = 'Password must be at least 8 characters';
    }
    if (cpw.isEmpty) {
      errs['confirmPassword'] = 'Confirm your password';
    } else if (cpw != pw) {
      errs['confirmPassword'] = 'Passwords do not match';
    }
    if (!_agreedToTerms) {
      errs['agreed'] = 'You must agree to the Terms of Service';
    }

    setState(() {
      _errors
        ..remove('password')
        ..remove('confirmPassword')
        ..remove('agreed')
        ..addAll(errs);
    });
    return errs.isEmpty;
  }

  void _handleSupplierNext() {
    if (_supplierStep == 1) {
      if (_validateSupplierStep1()) {
        setState(() => _supplierStep = 2);
      } else {
        _showSnack('Complete required representative fields', isError: true);
      }
    } else if (_supplierStep == 2) {
      if (_validateSupplierStep2()) {
        setState(() => _supplierStep = 3);
      } else {
        _showSnack('Complete enterprise & warehouse details', isError: true);
      }
    } else if (_supplierStep == 3) {
      if (_validateSupplierStep3()) {
        setState(() => _supplierStep = 4);
      } else {
        _showSnack('Attach the 3 required compliance documents', isError: true);
      }
    }
  }

  void _handleSupplierStepJump(int target) {
    if (target == _supplierStep) return;
    if (target < _supplierStep) {
      setState(() => _supplierStep = target);
      return;
    }
    if (target >= 2 && !_validateSupplierStep1()) {
      setState(() => _supplierStep = 1);
      return;
    }
    if (target >= 3 && !_validateSupplierStep2()) {
      setState(() => _supplierStep = 2);
      return;
    }
    if (target == 4 && !_validateSupplierStep3()) {
      setState(() => _supplierStep = 3);
      return;
    }
    setState(() => _supplierStep = target);
  }

  void _handleSubmitPreview() {
    if (_selectedRole == UserRole.supplier) {
      if (!_validateSupplierStep1()) {
        setState(() => _supplierStep = 1);
        return;
      }
      if (!_validateSupplierStep2()) {
        setState(() => _supplierStep = 2);
        return;
      }
      if (!_validateSupplierStep3()) {
        setState(() => _supplierStep = 3);
        return;
      }
      if (!_validatePasswordAndTerms()) {
        setState(() => _supplierStep = 4);
        return;
      }
      setState(() => _supplierSubmittedPreview = true);
      return;
    }

    // Customer & Seller validation
    final errs = <String, String>{};
    if (_fullNameController.text.trim().isEmpty) {
      errs['fullName'] = 'Full Name is required';
    }
    if (_phoneController.text.trim().isEmpty) {
      errs['phone'] = 'Ethiopian mobile number is required';
    } else if (!_isPhoneValid) {
      errs['phone'] = 'Must match +251 9... / 09... or 07...';
    }
    final email = _emailController.text.trim();
    if (email.isNotEmpty && !InputValidators.isValidEmail(email)) {
      errs['email'] = 'Invalid email format';
    }

    if (_selectedRole == UserRole.seller) {
      if (_nationalIdController.text.trim().isEmpty) {
        errs['nationalId'] = 'National Resident ID is required';
      }
      if (_shopNameController.text.trim().isEmpty) {
        errs['shopName'] = 'Shop / Store Name is required';
      }
      if (_tradeLicenseController.text.trim().isEmpty) {
        errs['tradeLicense'] = 'Trade License No. is required';
      }
      final tin = _tinController.text.trim();
      if (tin.isEmpty) {
        errs['tin'] = 'TIN Number is required';
      } else if (!InputValidators.isValidTin(tin)) {
        errs['tin'] = 'TIN Number must be 10 digits';
      }
    }

    setState(() {
      _errors
        ..clear()
        ..addAll(errs);
    });

    final passOk = _validatePasswordAndTerms();
    if (errs.isEmpty && passOk) {
      _showSnack(
        '${_selectedRole.shortTitle} registration UI validated successfully!',
      );
    } else {
      _showSnack('Please check the highlighted form fields', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final topColor = _supplierSubmittedPreview
        ? AppColors.brandWholesale
        : _step == 2
            ? _selectedRole.accentColor
            : AppColors.brandSecondary;

    return AuthShell(
      isLoginActive: false,
      topAccentColor: topColor,
      onSwitchToLogin: _navigateToLogin,
      onSwitchToRegister: () {},
      child: _supplierSubmittedPreview
          ? _buildSupplierUnderReviewState()
          : _step == 1
              ? _buildStep1RoleSelection()
              : _buildStep2Form(),
    );
  }

  // =========================================================================
  // STEP 1: SOCIAL SIGNUP + ROLE SELECTION CARDS
  // =========================================================================
  Widget _buildStep1RoleSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Select your account role',
          textAlign: TextAlign.center,
          style: AppTextStyles.headingLarge,
        ),
        const SizedBox(height: 4),
        const Text(
          "Join Ethiopia's verified digital commerce ecosystem",
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: 18),

        // Fast Social Sign-Up
        AuthSocialButtons(
          onGoogleTap: () => _showSnack(
            'Google Sign-Up UI tapped as ${_selectedRole.title}',
          ),
          onGitHubTap: () => _showSnack(
            'GitHub Sign-Up UI tapped as ${_selectedRole.title}',
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _selectedRole.accentColor,
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Registers directly with Google or GitHub as ',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                  children: [
                    TextSpan(
                      text: _selectedRole.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: _selectedRole.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Divider
        Row(
          children: [
            const Expanded(
              child: Divider(color: AppColors.borderDefault, thickness: 1),
            ),
            Flexible(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'OR CHOOSE ACCOUNT TYPE TO REGISTER',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.badgeText.copyWith(
                    color: AppColors.textSubtle,
                    fontSize: 9,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
            ),
            const Expanded(
              child: Divider(color: AppColors.borderDefault, thickness: 1),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // 3 Visual Role Cards
        ...UserRole.values.map(
          (role) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: RoleSelectionCard(
              role: role,
              isSelected: _selectedRole == role,
              onTap: () => setState(() => _selectedRole = role),
            ),
          ),
        ),
        const SizedBox(height: 4),

        // Courier Informative Notice Card
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.brandPrimaryLight.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.brandPrimaryLight.withValues(alpha: 0.22),
            ),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: 17,
                color: AppColors.brandPrimarySoft,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Looking to deliver as a Courier or Fleet Partner?',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Courier drivers and fleet vehicles are registered exclusively by MercatoX Administrators after background and vehicle verification.',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: AppColors.textMuted,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Continue Button
        PrimaryButton(
          label: 'Continue as ${_selectedRole.shortTitle}',
          trailingIcon: Icons.arrow_forward_rounded,
          onPressed: () {
            setState(() {
              _step = 2;
              _supplierStep = 1;
              _errors.clear();
            });
          },
        ),
        const SizedBox(height: 16),

        // Already have an account link
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Already have an account? ',
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
            GestureDetector(
              onTap: _navigateToLogin,
              child: const Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brandPrimarySoft,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================================
  // STEP 2: ROLE-SPECIFIC FORM
  // =========================================================================
  Widget _buildStep2Form() {
    final accent = _selectedRole.accentColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header Bar: Back + Role Badge
        Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.borderSubtle),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _step = 1;
                    _supplierStep = 1;
                  }),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_rounded,
                        size: 15,
                        color: AppColors.textMuted,
                      ),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Change Account Type',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Text(
                  '${_selectedRole.backendValue} ACCOUNT',
                  style: AppTextStyles.badgeText.copyWith(color: accent),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Role Title & Subtitle
        Text(
          '${_selectedRole.title} Register',
          style: AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 4),
        Text(
          _selectedRole.registrationSubtitle,
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: 16),

        if (_selectedRole == UserRole.supplier)
          _buildSupplierMultiStepForm()
        else
          _buildCustomerOrSellerForm(),
      ],
    );
  }

  // =========================================================================
  // CUSTOMER & SELLER FORM
  // =========================================================================
  Widget _buildCustomerOrSellerForm() {
    final isSeller = _selectedRole == UserRole.seller;
    final focusColor =
        isSeller ? AppColors.brandWholesale : AppColors.brandSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section 1 Header
        _SectionLabel(
          icon: Icons.person_outline_rounded,
          iconColor: focusColor,
          title: 'PERSONAL & CONTACT CREDENTIALS',
        ),
        const SizedBox(height: 12),

        // Full Name
        CustomTextField(
          controller: _fullNameController,
          label: 'Full Name',
          isRequired: true,
          hintText: 'e.g. Almaz Kebede',
          prefixIcon: Icons.badge_outlined,
          focusBorderColor: focusColor,
          errorText: _errors['fullName'],
          onChanged: (_) => _clearError('fullName'),
        ),
        const SizedBox(height: 13),

        // Ethiopian Phone Field
        _EthiopianPhoneInput(
          controller: _phoneController,
          isPhoneValid: _isPhoneValid,
          focusColor: focusColor,
          errorText: _errors['phone'],
          onChanged: (_) {
            _clearError('phone');
            setState(() {});
          },
        ),
        const SizedBox(height: 13),

        // Email (+ National Resident ID for Seller)
        if (isSeller) ...[
          CustomTextField(
            controller: _emailController,
            label: 'Email Address',
            optionalLabel: 'Optional',
            hintText: 'name@company.com',
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            focusBorderColor: focusColor,
            errorText: _errors['email'],
            onChanged: (_) => _clearError('email'),
          ),
          const SizedBox(height: 13),
          CustomTextField(
            controller: _nationalIdController,
            label: 'National Resident ID',
            isRequired: true,
            hintText: 'e.g. NID-4920491',
            prefixIcon: Icons.credit_card_outlined,
            focusBorderColor: focusColor,
            errorText: _errors['nationalId'],
            onChanged: (_) => _clearError('nationalId'),
          ),
        ] else
          CustomTextField(
            controller: _emailController,
            label: 'Email Address',
            optionalLabel: 'Optional',
            hintText: 'e.g. yourname@domain.com',
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            focusBorderColor: focusColor,
            errorText: _errors['email'],
            onChanged: (_) => _clearError('email'),
          ),

        // Section 2: Seller Business & Legal KYC Box
        if (isSeller) ...[
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.brandWholesale.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.brandWholesale.withValues(alpha: 0.30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionLabel(
                  icon: Icons.verified_outlined,
                  iconColor: AppColors.brandWholesaleLight,
                  textColor: AppColors.brandWholesaleLight,
                  title: 'BUSINESS LEGAL & STOREFRONT VERIFICATION',
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _shopNameController,
                  label: 'Shop / Store Name',
                  isRequired: true,
                  hintText: 'e.g. Merkato Wholesale Textiles & Spices',
                  prefixIcon: Icons.storefront_outlined,
                  focusBorderColor: AppColors.brandWholesale,
                  errorText: _errors['shopName'],
                  onChanged: (_) => _clearError('shopName'),
                ),
                const SizedBox(height: 12),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _tradeLicenseController,
                        label: 'Trade License No.',
                        isRequired: true,
                        hintText: 'TL-AA-849201',
                        focusBorderColor: AppColors.brandWholesale,
                        errorText: _errors['tradeLicense'],
                        onChanged: (_) => _clearError('tradeLicense'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _tinController,
                        label: 'TIN (10 Digits)',
                        isRequired: true,
                        hintText: '0012345678',
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        focusBorderColor: AppColors.brandWholesale,
                        errorText: _errors['tin'],
                        onChanged: (_) => _clearError('tin'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                _StyledDropdownField(
                  label: 'Business Operational Category',
                  value: _businessCategory,
                  items: _businessCategories,
                  focusColor: AppColors.brandWholesale,
                  onChanged: (v) {
                    if (v != null) setState(() => _businessCategory = v);
                  },
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _StyledDropdownField(
                        label: 'Market Zone',
                        value: _marketZone,
                        items: _marketZones,
                        focusColor: AppColors.brandWholesale,
                        onChanged: (v) {
                          if (v != null) setState(() => _marketZone = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StyledDropdownField(
                        label: 'Sub-City',
                        value: _subCity,
                        items: _subCities,
                        focusColor: AppColors.brandWholesale,
                        onChanged: (v) {
                          if (v != null) setState(() => _subCity = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _specificLocationController,
                  label: 'Specific Shop Location / Building / Stall No.',
                  hintText: 'e.g. Tana Commercial Mall, 1st Floor, Shop #104',
                  focusBorderColor: AppColors.brandWholesale,
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 18),

        // Section 3: Security Credentials
        ..._buildSecuritySection(focusColor: focusColor),

        const SizedBox(height: 14),
        _buildTermsCheckbox(activeColor: focusColor),
        const SizedBox(height: 18),

        // Submit Button
        PrimaryButton(
          label: 'Complete Registration',
          trailingIcon: Icons.arrow_forward_rounded,
          gradient: _selectedRole.actionGradient,
          shadowColor: focusColor,
          onPressed: _handleSubmitPreview,
        ),
      ],
    );
  }

  // =========================================================================
  // SUPPLIER 4-STEP REGISTRATION FLOW
  // =========================================================================
  Widget _buildSupplierMultiStepForm() {
    const focusColor = AppColors.brandRetail;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SupplierStepperHeader(
          currentStep: _supplierStep,
          onStepSelected: _handleSupplierStepJump,
        ),
        const SizedBox(height: 16),

        if (_supplierStep == 1) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: focusColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: focusColor.withValues(alpha: 0.22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionLabel(
                  icon: Icons.person_outline_rounded,
                  iconColor: AppColors.brandRetailLight,
                  textColor: AppColors.brandRetailLight,
                  title: 'STEP 1: REPRESENTATIVE CREDENTIALS',
                ),
                const SizedBox(height: 6),
                const Text(
                  'Enter the primary owner or authorized corporate representative details.',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _fullNameController,
                  label: 'Full Legal Name',
                  isRequired: true,
                  hintText: 'e.g. Almaz Kebede / Dawit Hailu',
                  focusBorderColor: focusColor,
                  errorText: _errors['fullName'],
                  onChanged: (_) => _clearError('fullName'),
                ),
                const SizedBox(height: 12),

                _EthiopianPhoneInput(
                  controller: _phoneController,
                  isPhoneValid: _isPhoneValid,
                  focusColor: focusColor,
                  errorText: _errors['phone'],
                  onChanged: (_) {
                    _clearError('phone');
                    setState(() {});
                  },
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _emailController,
                  label: 'Corporate Work Email',
                  optionalLabel: 'Optional',
                  hintText: 'sales@company.com',
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  focusBorderColor: focusColor,
                  errorText: _errors['email'],
                  onChanged: (_) => _clearError('email'),
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _nationalIdSupplierController,
                  label: 'Rep. Resident Fayda ID',
                  isRequired: true,
                  hintText: 'e.g. FAN-8492019',
                  focusBorderColor: focusColor,
                  errorText: _errors['nationalIdSupplier'],
                  onChanged: (_) => _clearError('nationalIdSupplier'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _SecondaryOutlineButton(
                label: 'Change Role',
                icon: Icons.arrow_back_rounded,
                onTap: () => setState(() {
                  _step = 1;
                  _supplierStep = 1;
                }),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Next: Enterprise',
                  trailingIcon: Icons.arrow_forward_rounded,
                  gradient: UserRole.supplier.actionGradient,
                  shadowColor: focusColor,
                  onPressed: _handleSupplierNext,
                ),
              ),
            ],
          ),
        ],

        if (_supplierStep == 2) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: focusColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: focusColor.withValues(alpha: 0.22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionLabel(
                  icon: Icons.business_outlined,
                  iconColor: AppColors.brandRetailLight,
                  textColor: AppColors.brandRetailLight,
                  title: 'STEP 2: ENTERPRISE & WAREHOUSE DEPOT',
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _companyNameController,
                  label: 'Enterprise / Supplier Legal Name',
                  isRequired: true,
                  hintText: 'e.g. Abyssinia Wholesale Importers PLC',
                  prefixIcon: Icons.business_outlined,
                  focusBorderColor: focusColor,
                  errorText: _errors['companyName'],
                  onChanged: (_) => _clearError('companyName'),
                ),
                const SizedBox(height: 12),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _tradeLicenseSupplierController,
                        label: 'Trade / Import License',
                        isRequired: true,
                        hintText: 'IMP-AA-748291',
                        focusBorderColor: focusColor,
                        errorText: _errors['tradeLicenseSupplier'],
                        onChanged: (_) => _clearError('tradeLicenseSupplier'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _tinSupplierController,
                        label: 'TIN (10 Digits)',
                        isRequired: true,
                        hintText: '0039281729',
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        focusBorderColor: focusColor,
                        errorText: _errors['tinSupplier'],
                        onChanged: (_) => _clearError('tinSupplier'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                _StyledDropdownField(
                  label: 'Supplier Operation Category',
                  value: _supplierCategory,
                  items: _supplierCategories,
                  focusColor: focusColor,
                  onChanged: (v) {
                    if (v != null) setState(() => _supplierCategory = v);
                  },
                ),
                const SizedBox(height: 12),

                _StyledDropdownField(
                  label: 'Bulk Order Supply Capacity',
                  value: _supplyCapacity,
                  items: _supplyCapacities,
                  focusColor: focusColor,
                  onChanged: (v) {
                    if (v != null) setState(() => _supplyCapacity = v);
                  },
                ),
                const SizedBox(height: 12),

                _StyledDropdownField(
                  label: 'Primary Logistics / Warehouse Depot Hub',
                  value: _warehouseZone,
                  items: _warehouseZones,
                  focusColor: focusColor,
                  onChanged: (v) {
                    if (v != null) setState(() => _warehouseZone = v);
                  },
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  controller: _warehouseAddressController,
                  label: 'Depot Facility Address & Loading Bay',
                  isRequired: true,
                  hintText: 'e.g. Block C4, Heavy Freight Gate 2',
                  focusBorderColor: focusColor,
                  errorText: _errors['warehouseAddress'],
                  onChanged: (_) => _clearError('warehouseAddress'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _SecondaryOutlineButton(
                label: 'Previous',
                icon: Icons.arrow_back_rounded,
                onTap: () => setState(() => _supplierStep = 1),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Next: Documents',
                  trailingIcon: Icons.arrow_forward_rounded,
                  gradient: UserRole.supplier.actionGradient,
                  shadowColor: focusColor,
                  onPressed: _handleSupplierNext,
                ),
              ),
            ],
          ),
        ],

        if (_supplierStep == 3) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: focusColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: focusColor.withValues(alpha: 0.22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionLabel(
                  icon: Icons.fact_check_outlined,
                  iconColor: AppColors.brandRetailLight,
                  textColor: AppColors.brandRetailLight,
                  title: 'STEP 3: LEGAL COMPLIANCE DOCUMENTS',
                ),
                const SizedBox(height: 6),
                const Text(
                  'Attach official legal documents for MOTRI & ERCA verification.',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 12),

                _DocUploadTile(
                  title: 'Trade / Business License',
                  subtitle: 'Current renewed trade, import or factory license',
                  required: true,
                  attachedFileName: _businessLicenseFile,
                  errorText: _errors['businessLicenseDoc'],
                  onAttach: () {
                    setState(() {
                      _businessLicenseFile = 'trade_license_2026.pdf';
                      _errors.remove('businessLicenseDoc');
                    });
                  },
                  onRemove: () => setState(() => _businessLicenseFile = null),
                ),
                const SizedBox(height: 10),

                _DocUploadTile(
                  title: 'TIN / VAT Certificate',
                  subtitle: 'Official Taxpayer Identification Certificate',
                  required: true,
                  attachedFileName: _tinCertificateFile,
                  errorText: _errors['tinCertificateDoc'],
                  onAttach: () {
                    setState(() {
                      _tinCertificateFile = 'tin_certificate_erca.pdf';
                      _errors.remove('tinCertificateDoc');
                    });
                  },
                  onRemove: () => setState(() => _tinCertificateFile = null),
                ),
                const SizedBox(height: 10),

                _DocUploadTile(
                  title: 'Commercial Registration (MOTRI)',
                  subtitle: 'Principal registration certificate issued by MOTRI',
                  required: true,
                  attachedFileName: _commercialRegFile,
                  errorText: _errors['commercialRegDoc'],
                  onAttach: () {
                    setState(() {
                      _commercialRegFile = 'motri_commercial_reg.pdf';
                      _errors.remove('commercialRegDoc');
                    });
                  },
                  onRemove: () => setState(() => _commercialRegFile = null),
                ),
                const SizedBox(height: 10),

                _DocUploadTile(
                  title: 'Owner / Manager Fayda ID',
                  subtitle: 'Ethiopian Fayda Digital ID, Kebele ID or Passport',
                  required: false,
                  badgeLabel: 'Recommended',
                  attachedFileName: _ownerIdFile,
                  onAttach: () {
                    setState(() => _ownerIdFile = 'owner_fayda_id.jpg');
                  },
                  onRemove: () => setState(() => _ownerIdFile = null),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _SecondaryOutlineButton(
                label: 'Previous',
                icon: Icons.arrow_back_rounded,
                onTap: () => setState(() => _supplierStep = 2),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Next: Security',
                  trailingIcon: Icons.arrow_forward_rounded,
                  gradient: UserRole.supplier.actionGradient,
                  shadowColor: focusColor,
                  onPressed: _handleSupplierNext,
                ),
              ),
            ],
          ),
        ],

        if (_supplierStep == 4) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: focusColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: focusColor.withValues(alpha: 0.22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ..._buildSecuritySection(
                  focusColor: focusColor,
                  passwordLabel: 'Master Password',
                  confirmLabel: 'Confirm Master Password',
                  sectionTitle: 'STEP 4: MASTER PASSWORD & ACTIVATION',
                ),
                const SizedBox(height: 14),

                // Application Summary Preview Card
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.inputBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderDefault),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline_rounded,
                                size: 15,
                                color: AppColors.brandRetailLight,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Application Summary',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Ready to activate',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppColors.brandRetailLight,
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: AppColors.borderSubtle, height: 14),
                      _SummaryRow(
                        label: 'Enterprise',
                        value: _companyNameController.text.trim().isEmpty
                            ? 'Not provided'
                            : _companyNameController.text.trim(),
                      ),
                      _SummaryRow(
                        label: 'Representative',
                        value: _fullNameController.text.trim().isEmpty
                            ? 'Not provided'
                            : _fullNameController.text.trim(),
                      ),
                      _SummaryRow(
                        label: 'Logistics Depot',
                        value: _warehouseZone,
                      ),
                      _SummaryRow(
                        label: 'Compliance Files',
                        value:
                            '${[_businessLicenseFile, _tinCertificateFile, _commercialRegFile, _ownerIdFile].where((e) => e != null).length} Uploaded',
                        valueColor: AppColors.brandRetailLight,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                _buildTermsCheckbox(activeColor: focusColor),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _SecondaryOutlineButton(
                label: 'Previous',
                icon: Icons.arrow_back_rounded,
                onTap: () => setState(() => _supplierStep = 3),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Complete Registration',
                  trailingIcon: Icons.arrow_forward_rounded,
                  gradient: UserRole.supplier.actionGradient,
                  shadowColor: focusColor,
                  onPressed: _handleSubmitPreview,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  // =========================================================================
  // SUPPLIER UNDER REVIEW CONFIRMATION UI
  // =========================================================================
  Widget _buildSupplierUnderReviewState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.brandWholesale.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.brandWholesale.withValues(alpha: 0.35),
              ),
            ),
            child: const Icon(
              Icons.schedule_rounded,
              size: 30,
              color: AppColors.brandWholesaleLight,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.brandWholesale.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(
                color: AppColors.brandWholesale.withValues(alpha: 0.35),
              ),
            ),
            child: const Text(
              'Account Under Review',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.brandWholesaleLight,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Wholesale Supplier Application Submitted!',
          textAlign: TextAlign.center,
          style: AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 6),
        const Text(
          'Your supplier registration and compliance files are pending verification by MercatoX administrators.',
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: 18),

        PrimaryButton(
          label: 'Go to Sign In Portal',
          trailingIcon: Icons.arrow_forward_rounded,
          gradient: const LinearGradient(
            colors: [AppColors.brandWholesale, AppColors.brandWholesaleHover],
          ),
          shadowColor: AppColors.brandWholesale,
          onPressed: _navigateToLogin,
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () {
            setState(() {
              _supplierSubmittedPreview = false;
              _step = 1;
              _supplierStep = 1;
            });
          },
          child: const Text(
            'Back to Registration',
            style: TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // REUSABLE FORM BUILDERS
  // =========================================================================
  List<Widget> _buildSecuritySection({
    required Color focusColor,
    String passwordLabel = 'Password',
    String confirmLabel = 'Confirm Password',
    String sectionTitle = 'SECURITY CREDENTIALS',
  }) {
    final password = _passwordController.text;
    final confirm = _confirmPasswordController.text;
    final score = InputValidators.passwordStrengthScore(password);
    final meta = PasswordStrengthMeter.strengthMeta(score);
    final isMatched = confirm.isNotEmpty && confirm == password;

    return [
      _SectionLabel(
        icon: Icons.lock_outline_rounded,
        iconColor: focusColor,
        title: sectionTitle,
      ),
      const SizedBox(height: 12),

      CustomTextField(
        controller: _passwordController,
        label: passwordLabel,
        isRequired: true,
        hintText: 'Minimum 8 characters',
        obscureText: _obscurePassword,
        focusBorderColor: focusColor,
        errorText: _errors['password'],
        trailingLabelWidget: password.isNotEmpty
            ? Text(
                meta.label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: meta.color,
                ),
              )
            : null,
        onChanged: (_) {
          _clearError('password');
          setState(() {});
        },
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: 17,
            color: AppColors.textMuted,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      PasswordStrengthMeter(password: password),
      const SizedBox(height: 13),

      CustomTextField(
        controller: _confirmPasswordController,
        label: confirmLabel,
        isRequired: true,
        hintText: 'Re-type password',
        obscureText: _obscureConfirmPassword,
        textInputAction: TextInputAction.done,
        focusBorderColor: focusColor,
        errorText: _errors['confirmPassword'],
        trailingLabelWidget: confirm.isNotEmpty && password.isNotEmpty
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isMatched ? Icons.check_rounded : Icons.close_rounded,
                    size: 12,
                    color:
                        isMatched ? AppColors.brandRetailLight : AppColors.errorLight,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    isMatched ? 'Matched' : 'Mismatch',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: isMatched
                          ? AppColors.brandRetailLight
                          : AppColors.errorLight,
                    ),
                  ),
                ],
              )
            : null,
        onChanged: (_) {
          _clearError('confirmPassword');
          setState(() {});
        },
        suffixIcon: IconButton(
          icon: Icon(
            _obscureConfirmPassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: 17,
            color: AppColors.textMuted,
          ),
          onPressed: () => setState(
            () => _obscureConfirmPassword = !_obscureConfirmPassword,
          ),
        ),
      ),
    ];
  }

  Widget _buildTermsCheckbox({required Color activeColor}) {
    final err = _errors['agreed'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _agreedToTerms = !_agreedToTerms;
              _errors.remove('agreed');
            });
          },
          borderRadius: BorderRadius.circular(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: Checkbox(
                  value: _agreedToTerms,
                  activeColor: activeColor,
                  onChanged: (v) {
                    setState(() {
                      _agreedToTerms = v ?? false;
                      _errors.remove('agreed');
                    });
                  },
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'I agree to the MercatoX Terms of Service and Verification Guidelines',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (err != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              err,
              style: const TextStyle(fontSize: 10.5, color: AppColors.errorLight),
            ),
          ),
      ],
    );
  }
}

// =========================================================================
// SUPPORTING PRIVATE UI WIDGETS
// =========================================================================

class _SectionLabel extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color textColor;
  final String title;

  const _SectionLabel({
    required this.icon,
    required this.iconColor,
    this.textColor = AppColors.textMuted,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: iconColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            title,
            style: AppTextStyles.sectionTitle.copyWith(color: textColor),
          ),
        ),
      ],
    );
  }
}

class _EthiopianPhoneInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isPhoneValid;
  final Color focusColor;
  final String? errorText;
  final ValueChanged<String> onChanged;

  const _EthiopianPhoneInput({
    required this.controller,
    required this.isPhoneValid,
    required this.focusColor,
    required this.errorText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: RichText(
                  overflow: TextOverflow.ellipsis,
                  text: const TextSpan(
                    text: 'Phone Number',
                    style: AppTextStyles.label,
                    children: [
                      TextSpan(
                        text: ' *',
                        style: TextStyle(color: AppColors.errorLight),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                isPhoneValid ? '✓ Valid format' : '09... or 07...',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: isPhoneValid
                      ? AppColors.brandRetailLight
                      : AppColors.textSubtle,
                ),
              ),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 11),
              decoration: BoxDecoration(
                color: AppColors.inputPrefixBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderDefault),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('🇪🇹', style: TextStyle(fontSize: 15)),
                  SizedBox(width: 6),
                  Text(
                    '+251',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomTextField(
                controller: controller,
                label: '',
                hintText: '911 22 33 44',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                focusBorderColor: focusColor,
                overrideBorderColor: isPhoneValid
                    ? AppColors.brandRetail.withValues(alpha: 0.45)
                    : null,
                errorText: hasError ? errorText : null,
                onChanged: onChanged,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StyledDropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final Color focusColor;
  final ValueChanged<String?> onChanged;

  const _StyledDropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.focusColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.inputPrefixBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderDefault),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: AppColors.authCardBg,
              iconEnabledColor: AppColors.textMuted,
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.textSecondary,
              ),
              items: items
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _DocUploadTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool required;
  final String? badgeLabel;
  final String? attachedFileName;
  final String? errorText;
  final VoidCallback onAttach;
  final VoidCallback onRemove;

  const _DocUploadTile({
    required this.title,
    required this.subtitle,
    required this.required,
    this.badgeLabel,
    required this.attachedFileName,
    this.errorText,
    required this.onAttach,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isUploaded = attachedFileName != null;
    final hasError = errorText != null && !isUploaded;

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: isUploaded
            ? AppColors.brandRetail.withValues(alpha: 0.08)
            : hasError
                ? AppColors.error.withValues(alpha: 0.06)
                : AppColors.inputBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUploaded
              ? AppColors.brandRetail.withValues(alpha: 0.45)
              : hasError
                  ? AppColors.error.withValues(alpha: 0.55)
                  : AppColors.borderDefault,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: required
                            ? AppColors.error.withValues(alpha: 0.12)
                            : AppColors.glassLight,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: required
                              ? AppColors.error.withValues(alpha: 0.25)
                              : AppColors.borderDefault,
                        ),
                      ),
                      child: Text(
                        required ? 'Required *' : (badgeLabel ?? 'Optional'),
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          color: required
                              ? AppColors.errorLight
                              : AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isUploaded)
                const Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: AppColors.brandRetailLight,
                ),
            ],
          ),
          const SizedBox(height: 3),
          Text(subtitle, style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
          const SizedBox(height: 8),

          if (isUploaded)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(
                  color: AppColors.brandRetail.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    size: 17,
                    color: AppColors.brandRetailLight,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      attachedFileName!,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: onRemove,
                    child: const Icon(
                      Icons.delete_outline_rounded,
                      size: 16,
                      color: AppColors.errorLight,
                    ),
                  ),
                ],
              ),
            )
          else
            InkWell(
              onTap: onAttach,
              borderRadius: BorderRadius.circular(9),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: hasError
                        ? AppColors.error.withValues(alpha: 0.5)
                        : AppColors.borderHover,
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 15,
                      color: AppColors.textMuted,
                    ),
                    SizedBox(width: 7),
                    Flexible(
                      child: Text(
                        'Tap to attach file (PDF, PNG, JPG)',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          if (hasError)
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                errorText!,
                style: const TextStyle(fontSize: 10, color: AppColors.errorLight),
              ),
            ),
        ],
      ),
    );
  }
}

class _SecondaryOutlineButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SecondaryOutlineButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 46),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        side: const BorderSide(color: AppColors.borderDefault),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        foregroundColor: AppColors.textSecondary,
      ),
      icon: Icon(icon, size: 15),
      label: Text(
        label,
        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 10.5, color: AppColors.textSubtle),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
