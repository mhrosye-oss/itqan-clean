import 'package:flutter/material.dart';

import 'colors.dart';
import 'spacing.dart';

class AppTheme {
  AppTheme._();

  static const String _uiFont = 'NotoNaskhArabic';

  static ThemeData get light {
    final baseText = ThemeData.light().textTheme.apply(fontFamily: _uiFont);
    final textTheme = baseText.apply(
      bodyColor: ItqanColors.ink,
      displayColor: ItqanColors.ink,
    ).copyWith(
      displayLarge: baseText.displayLarge?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.15,
      ),
      headlineLarge: baseText.headlineLarge?.copyWith(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      headlineMedium: baseText.headlineMedium?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.35,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.55,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        fontSize: 14,
        height: 1.5,
      ),
      bodySmall: baseText.bodySmall?.copyWith(
        fontSize: 12,
        height: 1.4,
      ),
      labelLarge: baseText.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: _uiFont,
      scaffoldBackgroundColor: ItqanColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ItqanColors.emerald,
        brightness: Brightness.light,
      ).copyWith(
        primary: ItqanColors.emerald,
        onPrimary: ItqanColors.white,
        secondary: ItqanColors.roseGold,
        onSecondary: ItqanColors.white,
        surface: ItqanColors.surface,
        onSurface: ItqanColors.ink,
        error: ItqanColors.error,
        onError: ItqanColors.white,
      ),
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: ItqanColors.surface,
        elevation: 4,
        shadowColor: ItqanColors.ink.withValues(alpha: 0.08),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: ItqanColors.border),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ItqanColors.cream,
        foregroundColor: ItqanColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: _uiFont,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ItqanColors.ink,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: ItqanColors.surface,
        selectedItemColor: ItqanColors.emerald,
        unselectedItemColor: ItqanColors.muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: ItqanColors.surface,
        indicatorColor: ItqanColors.emerald.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        height: 76,
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
              fontFamily: _uiFont,
              fontSize: 12,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: states.contains(WidgetState.selected)
                  ? ItqanColors.emerald
                  : ItqanColors.muted,
            )),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ItqanColors.emerald,
          foregroundColor: ItqanColors.white,
          minimumSize: const Size.fromHeight(54),
          textStyle: TextStyle(
            fontFamily: _uiFont,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ItqanColors.surface,
        hintStyle: const TextStyle(
          fontFamily: _uiFont,
          fontSize: 14,
          color: ItqanColors.muted,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ItqanRadius.lg),
          borderSide: const BorderSide(color: ItqanColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ItqanRadius.lg),
          borderSide: const BorderSide(color: ItqanColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ItqanRadius.lg),
          borderSide: const BorderSide(color: ItqanColors.emerald, width: 1.5),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ItqanColors.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      dividerColor: ItqanColors.border,
      iconTheme: const IconThemeData(color: ItqanColors.inkSoft),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ItqanColors.emeraldDark,
        contentTextStyle: TextStyle(
          fontFamily: _uiFont,
          color: ItqanColors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  /// Compatibility alias for any un-migrated legacy feature.
  static ThemeData get dark => light;
}
