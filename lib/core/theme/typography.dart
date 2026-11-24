import 'package:flutter/material.dart';

import 'colors.dart';

class ItqanTypography {
  ItqanTypography._();

  static const String uiFont = 'NotoNaskhArabic';
  static const String arabicFont = 'NotoNaskhArabic';

  // Keep Quranic text visually distinct from the compact, highly readable UI font.
  static const TextStyle arabicLarge = TextStyle(
    fontFamily: arabicFont,
    fontSize: 30,
    height: 2.0,
    color: ItqanColors.ink,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle arabicMedium = TextStyle(
    fontFamily: arabicFont,
    fontSize: 22,
    height: 1.9,
    color: ItqanColors.ink,
  );

  static const TextStyle arabicSmall = TextStyle(
    fontFamily: arabicFont,
    fontSize: 17,
    height: 1.75,
    color: ItqanColors.inkSoft,
  );

  static const TextStyle heading1 = TextStyle(
    fontFamily: uiFont,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: ItqanColors.ink,
    height: 1.2,
  );

  static const TextStyle heading3 = TextStyle(
    fontFamily: uiFont,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: ItqanColors.ink,
    height: 1.3,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: ItqanColors.inkSoft,
    height: 1.6,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: uiFont,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: ItqanColors.ink,
    height: 1.25,
  );

  static const TextStyle body = TextStyle(
    fontFamily: uiFont,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: ItqanColors.inkSoft,
    height: 1.55,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: ItqanColors.inkSoft,
    height: 1.45,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: uiFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: ItqanColors.muted,
    height: 1.35,
  );

  static const TextStyle label = TextStyle(
    fontFamily: uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: ItqanColors.inkSoft,
    height: 1.3,
  );

  static const TextStyle gold = TextStyle(
    fontFamily: uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: ItqanColors.emerald,
    height: 1.3,
  );
}
