import 'package:flutter/material.dart';

/// Design tokens and Light Theme specification for Sahyak Customer App.
/// Synchronized with App-Sahyak-Crew & Current-UI/FONTS (`PlusJakartaSans`, `Inter`, `JetBrainsMono`).
/// Strictly 100% Crisp High-Contrast Light Mode.
class AppTheme {
  static const String fontDisplay = 'PlusJakartaSans';
  static const String fontBody = 'Inter';
  static const String fontMono = 'JetBrainsMono';
  static const List<String> scriptFallback = ['NotoSansDevanagari', 'Inter', 'PlusJakartaSans'];

  static const Color primary = Color(0xFFD97706); // Amber-600
  static const Color primaryDark = Color(0xFFB45309); // Amber-700
  static const Color primaryLight = Color(0xFFFEF3C7); // Amber-100
  static const Color primarySoft = Color(0xFFFFFBEB); // Warm Alabaster Highlight

  static const Color background = Color(0xFFF8FAFC); // Slate-50 Canvas
  static const Color surface = Color(0xFFFFFFFF); // Pure White Surface
  static const Color surfaceMuted = Color(0xFFF1F5F9); // Slate-100
  static const Color obsidian = Color(0xFF0F172A); // Slate-900 Hero Contrast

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

  static const double cardRadius = 16.0;
  static const double buttonRadius = 12.0;

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x090F172A), blurRadius: 14, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x050F172A), blurRadius: 3, offset: Offset(0, 1)),
  ];

  static BoxDecoration cardDecoration({
    Color? color,
    Color? borderColor,
    double borderWidth = 1.0,
    double radius = cardRadius,
    bool elevated = true,
  }) {
    return BoxDecoration(
      color: color ?? surface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor ?? border, width: borderWidth),
      boxShadow: elevated ? cardShadow : null,
    );
  }

  static TextStyle display({
    double size = 17,
    FontWeight weight = FontWeight.w800,
    Color color = textPrimary,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: fontDisplay,
      fontFamilyFallback: scriptFallback,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing ?? (size >= 20 ? -0.45 : -0.25),
      height: height,
    );
  }

  static TextStyle body({
    double size = 13,
    FontWeight weight = FontWeight.w500,
    Color color = textSecondary,
    double? height,
  }) {
    return TextStyle(
      fontFamily: fontBody,
      fontFamilyFallback: scriptFallback,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle mono({
    double size = 13,
    FontWeight weight = FontWeight.w700,
    Color color = textPrimary,
    double letterSpacing = -0.1,
  }) {
    return TextStyle(
      fontFamily: fontMono,
      fontFamilyFallback: const [fontBody, 'NotoSansDevanagari'],
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static ThemeData get lightTheme {
    final textTheme = TextTheme(
      headlineSmall: display(size: 22, weight: FontWeight.w800),
      titleLarge: display(size: 18, weight: FontWeight.w800),
      titleMedium: display(size: 16, weight: FontWeight.w700),
      titleSmall: display(size: 14, weight: FontWeight.w700),
      bodyLarge: body(size: 15, weight: FontWeight.w500, color: textPrimary),
      bodyMedium: body(size: 13.5, weight: FontWeight.w500, color: textSecondary),
      bodySmall: body(size: 12, weight: FontWeight.w500, color: textMuted),
      labelLarge: display(size: 15, weight: FontWeight.w700, color: Colors.white),
      labelMedium: body(size: 12, weight: FontWeight.w700, color: textPrimary),
      labelSmall: body(size: 11, weight: FontWeight.w700, color: textMuted),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: fontBody,
      fontFamilyFallback: scriptFallback,
      textTheme: textTheme,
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
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        shape: const Border(bottom: BorderSide(color: border, width: 1)),
        iconTheme: const IconThemeData(color: textPrimary),
        titleTextStyle: display(size: 18, weight: FontWeight.w800, color: textPrimary),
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
          textStyle: display(size: 15.5, weight: FontWeight.w700, color: Colors.white),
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
          textStyle: display(size: 14.5, weight: FontWeight.w700, color: primaryDark),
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
