import 'package:flutter/material.dart';

/// Design tokens and Light Theme specification for Sahyak Customer App.
/// Derived from UXDify Home-Services benchmarks (Urban Company + Thumbtack).
/// Strictly 100% Crisp High-Contrast Light Mode.
class AppTheme {
  static const Color primary = Color(0xFFD97706); // Amber-600
  static const Color primaryDark = Color(0xFFB45309); // Amber-700
  static const Color primaryLight = Color(0xFFFEF3C7); // Amber-100
  
  static const Color background = Color(0xFFF8FAFC); // Slate-50 Canvas
  static const Color surface = Color(0xFFFFFFFF); // Pure White Surface
  static const Color surfaceMuted = Color(0xFFF1F5F9); // Slate-100
  
  static const Color textPrimary = Color(0xFF0F172A); // Slate-900 High Contrast
  static const Color textSecondary = Color(0xFF334155); // Slate-700
  static const Color textMuted = Color(0xFF64748B); // Slate-500
  
  static const Color border = Color(0xFFE2E8F0); // Slate-200 Hairline
  static const Color borderSubtle = Color(0xFFF1F5F9);
  static const Color borderStrong = Color(0xFFCBD5E1); // Slate-300 Sunlight Border
  
  static const Color verifiedGreen = Color(0xFF10B981); // Emerald-500
  static const Color verifiedGreenDark = Color(0xFF047857); // Emerald-700
  static const Color verifiedGreenBg = Color(0xFFECFDF5); // Emerald-50
  
  static const Color warningOrange = Color(0xFFF97316);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color errorBg = Color(0xFFFEF2F2);

  static const double cardRadius = 14.0;
  static const double buttonRadius = 12.0;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: verifiedGreen,
        surface: surface,
        surfaceContainerLowest: background,
        onPrimary: Colors.white,
        onSurface: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: const BorderSide(color: border, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDark,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Tactile spring & transition timings matched across Customer and Crew apps.
class AppMotion {
  static const int fastMs = 160;
  static const int sheetMs = 240;
  static const Curve easeOut = Curves.easeOutCubic;
}
