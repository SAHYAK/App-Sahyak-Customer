import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #09: Emerald-filled sovereign safety shield with white checkmark (`SH safe`).
class ShSafeSealPainter extends CustomPainter {
  const ShSafeSealPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final outer = Path()
      ..moveTo(0, -13)
      ..lineTo(11, -8.5)
      ..lineTo(11, 0.5)
      ..cubicTo(11, 8, 2, 12.5, 0, 13.5)
      ..cubicTo(-2, 12.5, -11, 8, -11, 0.5)
      ..lineTo(-11, -8.5)
      ..close();

    canvas.drawPath(
      outer,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SahyakPalette.emeraldBright, SahyakPalette.emeraldDark],
        ).createShader(const Rect.fromLTWH(-11, -13, 22, 27)),
    );

    final innerHighlight = Path()
      ..moveTo(0, -10)
      ..lineTo(8, -6.5)
      ..lineTo(8, 0.5)
      ..cubicTo(8, 6, 1.5, 9.5, 0, 10.5)
      ..cubicTo(-1.5, 9.5, -8, 6, -8, 0.5)
      ..lineTo(-8, -6.5)
      ..close();
    canvas.drawPath(innerHighlight, Paint()..color = Colors.white.withAlpha(45));

    final check = Path()
      ..moveTo(-4.5, 0.5)
      ..lineTo(-1.2, 3.8)
      ..lineTo(5, -3);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #10: Amber pricing ledger with docked golden Rupee (`₹`) badge (`View Rate Card`).
class RateCardPainter extends CustomPainter {
  const RateCardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final docRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-10, -12, 20, 24),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(docRect, Paint()..color = Colors.white);
    canvas.drawRRect(
      docRect,
      Paint()
        ..color = SahyakPalette.amberDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9,
    );

    canvas.drawLine(
      const Offset(-5.5, -5),
      const Offset(5.5, -5),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    final linePaint = Paint()
      ..color = SahyakPalette.slateMuted
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-5.5, 0), const Offset(2, 0), linePaint);
    canvas.drawLine(const Offset(-5.5, 5), const Offset(5.5, 5), linePaint);

    const badgeCenter = Offset(9, 8);
    canvas.drawCircle(badgeCenter, 5.5, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawCircle(
      badgeCenter,
      5.5,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    final tp = TextPainter(
      text: const TextSpan(
        text: '₹',
        style: TextStyle(color: Colors.white, fontSize: 8.2, fontWeight: FontWeight.w800),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(badgeCenter.dx - tp.width / 2, badgeCenter.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #11: Open amber circular arc + arrow framing bold `30d` warranty badge.
class Warranty30dPainter extends CustomPainter {
  const Warranty30dPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    canvas.drawCircle(Offset.zero, 12, Paint()..color = Colors.white);
    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: 12),
      -math.pi * 0.25,
      math.pi * 1.65,
      false,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.1
        ..strokeCap = StrokeCap.round,
    );

    final arrow = Path()
      ..moveTo(8, -8)
      ..lineTo(12, -5)
      ..lineTo(11, -11);
    canvas.drawPath(
      arrow,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final tp = TextPainter(
      text: const TextSpan(
        text: '30d',
        style: TextStyle(color: SahyakPalette.slateDark, fontSize: 10.2, fontWeight: FontWeight.w900),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #12: Twin architectural skyline towers + live emerald city hub beacon.
class PartnerHubCityPainter extends CustomPainter {
  const PartnerHubCityPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final leftTower = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-11, -4, 9, 15),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(leftTower, Paint()..color = SahyakPalette.cream);
    canvas.drawRRect(
      leftTower,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    final rightTower = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-2, -10, 12, 21),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(rightTower, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawRRect(
      rightTower,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    final winPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(2, -5), const Offset(6, -5), winPaint);
    canvas.drawLine(const Offset(2, 0), const Offset(6, 0), winPaint);

    const beaconCenter = Offset(10, -10);
    canvas.drawCircle(beaconCenter, 3.8, Paint()..color = SahyakPalette.emeraldBright);
    canvas.drawCircle(
      beaconCenter,
      3.8,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #14: Architectural floorplan (`Job Scope`).
class JobScopePlanPainter extends CustomPainter {
  const JobScopePlanPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final outer = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-11, -10, 22, 20),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(outer, Paint()..color = Colors.white);
    canvas.drawRect(const Rect.fromLTWH(-9.5, -8.5, 8, 17), Paint()..color = SahyakPalette.cream);

    final wallPaint = Paint()
      ..color = SahyakPalette.slateMuted
      ..strokeWidth = 1.5;
    canvas.drawLine(const Offset(0, -10), const Offset(0, 10), wallPaint);
    canvas.drawLine(const Offset(0, 0), const Offset(11, 0), wallPaint);

    canvas.drawRRect(
      outer,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(const Offset(-5.5, 0), 2.3, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
