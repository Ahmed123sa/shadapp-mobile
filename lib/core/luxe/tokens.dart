import 'package:flutter/material.dart';

/// Luxe design tokens (Plan 1). Values are copied from the mockup CSS
/// (`design/mobile/*-mockup.html`), not eyeballed. Kept separate from
/// `ShadColors` so screens that are not migrated yet do not change.
class Lx {
  Lx._();

  // Surfaces
  // Brand identity 2026: charcoal base (70%), soft white type (20%), crimson
  // accent (10%). Crimson is only ever a fill: as text on charcoal it measures
  // 1.92:1, so red text uses the 50% tint (crimsonInk) instead.
  static const Color page = Color(0xFF1C1C1C);
  static const Color rail = Color(0xFF171717);
  static const Color surface = Color(0xFF272727);
  static const Color sheet = Color(0xFF2E2E2E);

  // Ink
  static const Color ink = Color(0xFFF0F0F0);
  static const Color ink2 = Color(0xFFC6C6C6); // soft white 80%
  static const Color muted = Color(0xFFA6A6A6); // soft white 65%
  static const Color faint = Color(0xFF999999); // lowest text step, 4.77:1 on sheet

  // Lines (ink at 7% / 12%)
  static const Color line = Color(0x12F0F0F0);
  static const Color line2 = Color(0x1FF0F0F0);

  // Accent + status
  static const Color crimson = Color(0xFF941414);
  static const Color crimsonInk = Color(0xFFCA8A8A); // brand crimson 50% tint, red text/icons
  static const Color ok = Color(0xFF8FB98B);
  static const Color wait = Color(0xFFC9B27A);
  static const Color tuscan = Color(0xFFA8986A);
  static const Color danger = Color(0xFFCA8A8A);
  // Red presence: crimson marks where you are and the one figure that leads.
  static const Color attention = Color(0xFF2D1B1B); // crimson 14% over page
  static const Color attentionLine = Color(0x61CA8A8A);
  static const Color navOn = Color(0x38941414); // crimson 22%, active nav item

  // Card
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [surface, surface],
  );
  static const LinearGradient cardApGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x24941414), Color(0x24941414)],
  );
  static const Color cardBorder = Color(0x12F0F0F0);
  static const Color cardApBorder = Color(0x61CA8A8A);

  // Radii
  static const double rCard = 16;
  static const double rSheet = 24;
  static const double rPill = 999;

  // Font families (registered in pubspec.yaml)
  static const String serif = 'LxSerif';
  static const String sans = 'LxSans';
  static const String arabic = 'LxArabic';

  /// Arabic text uses Tajawal, everything else Archivo SemiExpanded (falls back to Tajawal
  /// for mixed strings, like the mockup's font stack).
  static String family(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar' ? arabic : sans;

  static TextStyle text(BuildContext context, {double size = 13, FontWeight weight = FontWeight.w400, Color color = ink, double? height}) =>
      TextStyle(fontFamily: family(context), fontFamilyFallback: const [arabic, sans], fontSize: size, fontWeight: weight, color: color, height: height);

  /// Headings. English: Playfair Display Italic from 22px up (the brand title
  /// face), Archivo SemiBold below that where an italic serif stops being
  /// legible. Arabic keeps Tajawal. Digits and amounts use [num], not this.
  static TextStyle display(BuildContext context, {double size = 24, Color color = ink}) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    if (ar) {
      return TextStyle(
        fontFamily: arabic,
        fontFamilyFallback: const [sans],
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: color,
        height: 1.25,
      );
    }
    if (size >= 22) {
      return TextStyle(
        fontFamily: serif,
        fontFamilyFallback: const [arabic],
        fontStyle: FontStyle.italic,
        fontSize: size,
        fontWeight: FontWeight.w500,
        fontVariations: const [FontVariation('wght', 500)],
        color: color,
        height: 1.15,
      );
    }
    return TextStyle(
      fontFamily: sans,
      fontFamilyFallback: const [arabic],
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.25,
    );
  }

  /// Amounts, counts, dates: Archivo SemiExpanded, Latin digits in both languages.
  static TextStyle num(BuildContext context, {double size = 20, Color color = ink, FontWeight weight = FontWeight.w600}) =>
      TextStyle(
        fontFamily: sans,
        fontFamilyFallback: const [arabic],
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.2,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

/// Status of a row / chip: drives the dot colour.
enum LxStatus { ok, wait, bad, off }

Color lxStatusColor(LxStatus s) {
  switch (s) {
    case LxStatus.ok:
      return Lx.ok;
    case LxStatus.wait:
      return Lx.wait;
    case LxStatus.bad:
      return Lx.crimsonInk;
    case LxStatus.off:
      return Lx.muted;
  }
}

/// 14500 → "14,500", 1234.5 → "1,234.50" (the mockup's grouped numbers).
String lxFormatMoney(num v) {
  final d = v.toDouble();
  final s = d.toStringAsFixed(d == d.roundToDouble() ? 0 : 2);
  final parts = s.split('.');
  final whole = parts[0].replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return parts.length > 1 ? '$whole.${parts[1]}' : whole;
}
