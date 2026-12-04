import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Supported Sahyak brand aesthetics switchable live from Profile.
enum SahyakBrandTheme { black, blue, amber }

/// Design tokens and Light Theme specification for Sahyak Customer App.
/// Defaults to "Obsidian Black" (`#18181B`) matching black crew uniforms while keeping
/// "Men in Blue" (`#2563EB`) and "Classic Amber" (`#D97706`) intact for live testing.
class AppTheme {
  static const String fontDisplay = 'PlusJakartaSans';
  static const String fontBody = 'Inter';
  static const String fontMono = 'JetBrainsMono';
  static const List<String> scriptFallback = ['NotoSansDevanagari', 'Inter', 'PlusJakartaSans'];

  static const String _brandKey = 'sahyak_brand_theme';
  static final ValueNotifier<SahyakBrandTheme> brandNotifier =
      ValueNotifier<SahyakBrandTheme>(SahyakBrandTheme.black);

  static SahyakBrandTheme get brand => brandNotifier.value;
  static bool get isBlack => brandNotifier.value == SahyakBrandTheme.black;
  static bool get isBlue => brandNotifier.value == SahyakBrandTheme.blue;

  static Future<void> initBrand() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_brandKey);
      brandNotifier.value = switch (saved) {
        'amber' => SahyakBrandTheme.amber,
        'blue' => SahyakBrandTheme.blue,
        _ => SahyakBrandTheme.black,
      };
    } catch (_) {
      // Keep Obsidian Black default if preferences storage is unavailable.
    }
  }

  static Future<void> setBrand(SahyakBrandTheme next) async {
    if (brandNotifier.value != next) {
      brandNotifier.value = next;
      _markTreeNeedsBuild();
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_brandKey, next.name);
    } catch (_) {}
  }

  static void _markTreeNeedsBuild() {
    final binding = WidgetsBinding.instance;
    final root = binding.rootElement;
    if (root == null) return;
    void markAll() {
      void visit(Element el) {
        el.markNeedsBuild();
        el.visitChildren(visit);
      }
      visit(root);
    }

    final phase = binding.schedulerPhase;
    if (phase == SchedulerPhase.idle || phase == SchedulerPhase.postFrameCallbacks) {
      markAll();
    } else {
      binding.addPostFrameCallback((_) => markAll());
    }
  }

  static const Set<String> _heroAssetPaths = {
    'assets/images/plumbing_service.jpg',
    'assets/images/electrician_service.jpg',
    'assets/images/carpenter_service.jpg',
    'assets/images/masonry_work.jpg',
    'assets/images/pro_ramesh_sharma.jpg',
  };

  /// Resolves crew & catalog photography for the active brand uniform palette.
  static String resolveAsset(String assetPath) {
    final folder = switch (brand) {
      SahyakBrandTheme.black => 'black',
      SahyakBrandTheme.blue => 'blue',
      SahyakBrandTheme.amber => '',
    };
    if (folder.isEmpty) return assetPath;
    if (_heroAssetPaths.contains(assetPath)) {
      return assetPath.replaceFirst('assets/images/', 'assets/images/$folder/');
    }
    if (assetPath.startsWith('assets/images/services/')) {
      return assetPath.replaceFirst('assets/images/services/', 'assets/images/services_$folder/');
    }
    return assetPath;
  }

  static Color get primary => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFF18181B),
        SahyakBrandTheme.blue => const Color(0xFF2563EB),
        SahyakBrandTheme.amber => const Color(0xFFD97706),
      };
  static Color get primaryDark => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFF09090B),
        SahyakBrandTheme.blue => const Color(0xFF1E40AF),
        SahyakBrandTheme.amber => const Color(0xFFB45309),
      };
  static Color get primaryBright => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFF52525B),
        SahyakBrandTheme.blue => const Color(0xFF3B82F6),
        SahyakBrandTheme.amber => const Color(0xFFF59E0B),
      };
  static Color get primaryDeep => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFF09090B),
        SahyakBrandTheme.blue => const Color(0xFF1E3A8A),
        SahyakBrandTheme.amber => const Color(0xFF92400E),
      };
  static Color get primaryLight => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFFE4E4E7),
        SahyakBrandTheme.blue => const Color(0xFFDBEAFE),
        SahyakBrandTheme.amber => const Color(0xFFFEF3C7),
      };
  static Color get primarySoft => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFFF4F4F5),
        SahyakBrandTheme.blue => const Color(0xFFEFF6FF),
        SahyakBrandTheme.amber => const Color(0xFFFFFBEB),
      };
  static Color get primaryBorder => switch (brand) {
        SahyakBrandTheme.black => const Color(0xFFD4D4D8),
        SahyakBrandTheme.blue => const Color(0xFFBFDBFE),
        SahyakBrandTheme.amber => const Color(0xFFFDE68A),
      };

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
      colorScheme: ColorScheme.light(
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
          side: BorderSide(color: primary, width: 1.5),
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
