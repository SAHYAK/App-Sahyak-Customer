import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #09: Specialist En Route — service scooter with amber rear toolkit & motion trails.
class SpecialistEnRoutePainter extends CustomPainter {
  const SpecialistEnRoutePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final box = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-12.5, -6.5, 9, 8),
      const Radius.circular(1.8),
    );
    canvas.drawRRect(box, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawRRect(
      box,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final frame = Path()
      ..moveTo(-10, 4)
      ..lineTo(5, 4)
      ..lineTo(8, -6)
      ..lineTo(12, -6);
    canvas.drawPath(
      frame,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final accent = Path()
      ..moveTo(-2, 4)
      ..lineTo(1, -2)
      ..lineTo(7, -2);
    canvas.drawPath(
      accent,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    for (final cx in const [-7.5, 9.0]) {
      final center = Offset(cx, 7.5);
      canvas.drawCircle(center, 3.8, Paint()..color = Colors.white);
      canvas.drawCircle(
        center,
        3.8,
        Paint()
          ..color = SahyakPalette.slateDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
      );
    }

    canvas.drawLine(
      const Offset(-15.5, -2),
      const Offset(-13.8, -2),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(-15.8, 2),
      const Offset(-13.8, 2),
      Paint()
        ..color = SahyakPalette.slateMuted
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #10: Start OTP Gate — 4-dot keypad lock under security shackle.
class StartOtpGatePainter extends CustomPainter {
  const StartOtpGatePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final shackle = Path()
      ..moveTo(-5, -3)
      ..cubicTo(-5, -11.5, 5, -11.5, 5, -8)
      ..lineTo(5, -3);
    canvas.drawPath(
      shackle,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    final body = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-13, -3, 26, 14),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(body, Paint()..color = Colors.white);
    canvas.drawRRect(
      body,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9,
    );

    for (final dx in const [-7.5, -2.5, 2.5]) {
      canvas.drawCircle(Offset(dx, 4), 1.8, Paint()..color = SahyakPalette.amber);
    }
    canvas.drawCircle(const Offset(7.5, 4), 1.8, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #11: Police Verified — emerald hexagonal crest with white star.
class PoliceVerifiedPainter extends CustomPainter {
  const PoliceVerifiedPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final hex = Path()
      ..moveTo(0, -13)
      ..lineTo(11, -7)
      ..lineTo(9, 6)
      ..lineTo(0, 13)
      ..lineTo(-9, 6)
      ..lineTo(-11, -7)
      ..close();
    canvas.drawPath(
      hex,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SahyakPalette.emeraldBright, SahyakPalette.emeraldDark],
        ).createShader(const Rect.fromLTWH(-11, -13, 22, 26)),
    );
    canvas.drawPath(
      hex,
      Paint()
        ..color = const Color(0xFF065F46)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeJoin = StrokeJoin.round,
    );

    final star = Path()
      ..moveTo(0, -7)
      ..lineTo(2, -2)
      ..lineTo(7, -2)
      ..lineTo(3, 1)
      ..lineTo(4.5, 6)
      ..lineTo(0, 3)
      ..lineTo(-4.5, 6)
      ..lineTo(-3, 1)
      ..lineTo(-7, -2)
      ..lineTo(-2, -2)
      ..close();
    canvas.drawPath(star, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #12: Live Status Sync — opposing slate and emerald telemetry arcs around amber core.
class LiveStatusSyncPainter extends CustomPainter {
  const LiveStatusSyncPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: 10),
      -math.pi * 0.85,
      math.pi * 0.65,
      false,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    final topArrow = Path()
      ..moveTo(5, -10)
      ..lineTo(9, -6)
      ..lineTo(4, -3);
    canvas.drawPath(
      topArrow,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: 10),
      math.pi * 0.15,
      math.pi * 0.65,
      false,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    final bottomArrow = Path()
      ..moveTo(-5, 10)
      ..lineTo(-9, 6)
      ..lineTo(-4, 3);
    canvas.drawPath(
      bottomArrow,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(Offset.zero, 2.8, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
