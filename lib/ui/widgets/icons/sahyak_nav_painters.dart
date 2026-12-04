import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Base painter capturing the active brand theme so CustomPaint repaints on live switch.
abstract class SahyakThemedPainter extends CustomPainter {
  final SahyakBrandTheme brand;
  SahyakThemedPainter() : brand = AppTheme.brand;

  @override
  bool shouldRepaint(covariant SahyakThemedPainter old) => old.brand != brand;
}

/// Shared palette and coordinate prep for bespoke Sahyak architectural duotone painters.
class SahyakPalette {
  static Color get amberBright => AppTheme.primaryBright;
  static Color get amber => AppTheme.primary;
  static Color get amberDark => AppTheme.primaryDark;
  static Color get amberDeep => AppTheme.primaryDeep;
  static Color get cream => AppTheme.primaryLight;
  static Color get creamLight => AppTheme.primarySoft;
  static const Color slateDark = Color(0xFF1E293B);
  static const Color slateMid = Color(0xFF475569);
  static const Color slateMuted = Color(0xFF94A3B8);
  static const Color emeraldBright = Color(0xFF10B981);
  static const Color emerald = Color(0xFF059669);
  static const Color emeraldDark = Color(0xFF047857);
  static const Color waterLight = Color(0xFF38BDF8);
  static const Color waterBlue = Color(0xFF0284C7);

  static Shader amberShader([Rect? bounds]) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [amberBright, amber, amberDark],
      ).createShader(bounds ?? const Rect.fromLTWH(-14, -14, 28, 28));

  static void prepare(Canvas canvas, Size size) {
    canvas.scale(size.width / 32.0, size.height / 32.0);
    canvas.translate(16.0, 16.0);
  }
}

/// Tile #01: Architectural roof + shield-base house (`Sahyak` bottom nav tab).
class SahyakTabPainter extends SahyakThemedPainter {
  final bool active;
  SahyakTabPainter({required this.active});

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final housePath = Path()
      ..moveTo(-12, 0)
      ..lineTo(0, -11)
      ..lineTo(12, 0)
      ..lineTo(12, 10)
      ..quadraticBezierTo(12, 13, 9, 13)
      ..lineTo(-9, 13)
      ..quadraticBezierTo(-12, 13, -12, 10)
      ..close();

    if (active) {
      canvas.drawPath(
        housePath,
        Paint()..shader = SahyakPalette.amberShader(),
      );
      final doorPath = Path()
        ..moveTo(-3.5, 13)
        ..lineTo(-3.5, 5.5)
        ..quadraticBezierTo(0, 2.5, 3.5, 5.5)
        ..lineTo(3.5, 13)
        ..close();
      canvas.drawPath(doorPath, Paint()..color = SahyakPalette.creamLight);
    } else {
      canvas.drawPath(
        housePath,
        Paint()
          ..color = SahyakPalette.slateMid
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.9
          ..strokeJoin = StrokeJoin.round,
      );
      final doorPath = Path()
        ..moveTo(-3.5, 13)
        ..lineTo(-3.5, 6)
        ..quadraticBezierTo(0, 3.5, 3.5, 6)
        ..lineTo(3.5, 13);
      canvas.drawPath(
        doorPath,
        Paint()
          ..color = SahyakPalette.slateMid
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..strokeCap = StrokeCap.round,
      );
    }

    final roofPath = Path()
      ..moveTo(-14, 1)
      ..lineTo(0, -12)
      ..lineTo(14, 1);
    canvas.drawPath(
      roofPath,
      Paint()
        ..color = active ? SahyakPalette.amberDeep : SahyakPalette.slateMid
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant SahyakTabPainter old) =>
      old.brand != brand || old.active != active;
}

/// Tile #02: Service job clipboard with emerald confirmation checkmark (`Bookings` tab).
class BookingsTabPainter extends SahyakThemedPainter {
  final bool active;
  BookingsTabPainter({required this.active});

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final frameColor = active ? SahyakPalette.slateDark : SahyakPalette.slateMid;

    final boardRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-10, -10, 20, 22),
      const Radius.circular(4),
    );
    canvas.drawRRect(boardRect, Paint()..color = active ? Colors.white : Colors.transparent);
    canvas.drawRRect(
      boardRect,
      Paint()
        ..color = frameColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    final clipRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-5, -13, 10, 5),
      const Radius.circular(2),
    );
    canvas.drawRRect(
      clipRect,
      active ? (Paint()..shader = SahyakPalette.amberShader()) : (Paint()..color = SahyakPalette.slateMid),
    );

    canvas.drawLine(
      const Offset(-5, -2),
      const Offset(5, -2),
      Paint()
        ..color = SahyakPalette.slateMuted
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );

    final checkPath = Path()
      ..moveTo(-5, 5)
      ..lineTo(-1.5, 8.5)
      ..lineTo(5.5, 2);
    canvas.drawPath(
      checkPath,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant BookingsTabPainter old) =>
      old.brand != brand || old.active != active;
}

/// Tile #03: Framed homeowner medallion (`Profile` tab).
class ProfileTabPainter extends SahyakThemedPainter {
  final bool active;
  ProfileTabPainter({required this.active});

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final ringColor = active ? SahyakPalette.slateDark : SahyakPalette.slateMid;

    if (active) {
      canvas.drawCircle(
        Offset.zero,
        12,
        Paint()..color = SahyakPalette.cream.withAlpha(140),
      );
    }
    canvas.drawCircle(
      Offset.zero,
      12,
      Paint()
        ..color = ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(
      const Offset(0, -3.5),
      3.6,
      Paint()..color = ringColor,
    );

    final shoulders = Path()
      ..moveTo(-6.5, 8.5)
      ..cubicTo(-5, 3.5, 5, 3.5, 6.5, 8.5);
    canvas.drawPath(
      shoulders,
      Paint()
        ..color = active ? SahyakPalette.amber : SahyakPalette.slateMid
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant ProfileTabPainter old) =>
      old.brand != brand || old.active != active;
}

/// Tile #04: Precision Service Job Toolkit Bag (replaces grocery cart).
class ServiceJobBagPainter extends SahyakThemedPainter {
  ServiceJobBagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final bagRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-12, -5, 24, 16),
      const Radius.circular(4),
    );
    canvas.drawRRect(bagRect, Paint()..color = SahyakPalette.cream);
    canvas.drawRRect(
      bagRect,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9,
    );

    final handle = Path()
      ..moveTo(-5, -5)
      ..lineTo(-5, -9)
      ..cubicTo(-5, -10.8, -3.5, -11.5, -2, -11.5)
      ..lineTo(2, -11.5)
      ..cubicTo(3.5, -11.5, 5, -10.8, 5, -9)
      ..lineTo(5, -5);
    canvas.drawPath(
      handle,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawLine(
      const Offset(-12, 2),
      const Offset(12, 2),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 1.8,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-2.5, 0, 5, 4), const Radius.circular(1)),
      Paint()..color = SahyakPalette.slateDark,
    );
  }

}

/// Tile #13: Branded location teardrop enclosing crisp white home silhouette.
class HomeAddressPinPainter extends SahyakThemedPainter {
  HomeAddressPinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final pin = Path()
      ..moveTo(0, -13)
      ..cubicTo(6.5, -13, 11, -8.5, 11, -2.5)
      ..cubicTo(11, 4.5, 0, 13, 0, 13)
      ..cubicTo(0, 13, -11, 4.5, -11, -2.5)
      ..cubicTo(-11, -8.5, -6.5, -13, 0, -13)
      ..close();

    canvas.drawPath(pin, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawPath(
      pin,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeJoin = StrokeJoin.round,
    );

    final innerHome = Path()
      ..moveTo(0, -7.5)
      ..lineTo(5, -3)
      ..lineTo(5, 2)
      ..lineTo(-5, 2)
      ..lineTo(-5, -3)
      ..close();
    canvas.drawPath(innerHome, Paint()..color = Colors.white);
  }
}
