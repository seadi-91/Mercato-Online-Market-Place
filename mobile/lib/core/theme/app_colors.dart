import 'package:material_ui/material_ui.dart';

/// MercatoX Universal Brand Color Palette mirrored from web `globals.css`
/// and `(auth)` portal design tokens.
class AppColors {
  AppColors._();

  // Brand Core Tokens (--brand-*)
  static const Color brandPrimary = Color(0xFF4F46E5); // Indigo-600
  static const Color brandPrimaryLight = Color(0xFF6366F1); // Indigo-500
  static const Color brandPrimarySoft = Color(0xFF818CF8); // Indigo-400
  static const Color brandPrimaryHover = Color(0xFF4338CA); // Indigo-700

  static const Color brandSecondary = Color(0xFF06B6D4); // Cyan-500
  static const Color brandSecondaryLight = Color(0xFF22D3EE); // Cyan-400
  static const Color brandSecondarySoft = Color(0xFF67E8F9); // Cyan-300
  static const Color brandAccent = Color(0xFF0EA5E9); // Sky-500

  // Role & Commerce Domain Tokens
  static const Color brandWholesale = Color(0xFFF59E0B); // Amber-500 (Seller)
  static const Color brandWholesaleLight = Color(0xFFFBBF24); // Amber-400
  static const Color brandWholesaleHover = Color(0xFFD97706); // Amber-600

  static const Color brandRetail = Color(0xFF10B981); // Emerald-500 (Supplier)
  static const Color brandRetailLight = Color(0xFF34D399); // Emerald-400
  static const Color brandRetailHover = Color(0xFF059669); // Emerald-600

  // Dark / Auth Surfaces (Obsidian + Auth Card #0D121F)
  static const Color backgroundDark = Color(0xFF09090B); // --app-bg
  static const Color backgroundTwilight = Color(0xFF070D1E); // System navy bg
  static const Color surfaceDark = Color(0xFF121215); // --app-surface
  static const Color authCardBg = Color(0xFF0D121F); // bg-[#0d121f]/95
  static const Color inputBg = Color(0x66000000); // bg-black/40
  static const Color inputPrefixBg = Color(0x80000000); // bg-black/50

  // Borders & Dividers
  static const Color borderSubtle = Color(0x14FFFFFF); // white/8
  static const Color borderDefault = Color(0x1AFFFFFF); // white/10
  static const Color borderHover = Color(0x33FFFFFF); // white/20

  // Glass Overlays
  static const Color glassLight = Color(0x0AFFFFFF); // white/4
  static const Color glassHover = Color(0x14FFFFFF); // white/8

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFD4D4D8); // zinc-300
  static const Color textMuted = Color(0xFFA1A1AA); // zinc-400
  static const Color textSubtle = Color(0xFF71717A); // zinc-500

  // Semantic Status
  static const Color error = Color(0xFFF43F5E); // rose-500
  static const Color errorLight = Color(0xFFFB7185); // rose-400
  static const Color warning = Color(0xFFF59E0B); // amber-500
  static const Color success = Color(0xFF10B981); // emerald-500

  // Light Mode Tokens (for AppTheme.lightTheme completeness)
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF8FAFC);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMutedLight = Color(0xFF64748B);

  // Gradients
  static const LinearGradient primaryCtaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [brandPrimaryLight, brandPrimary, brandSecondary],
  );

  static const LinearGradient brandLogoGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [brandPrimary, brandPrimaryLight, brandSecondaryLight],
  );
}
