import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #01: Morning Slot — rising amber half-sun over charcoal horizon.
class MorningSlotPainter extends CustomPainter {
  const MorningSlotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(0, 5), radius: 9),
      math.pi,
      math.pi,
      true,
      Paint()..shader = SahyakPalette.amberShader(),
    );
    final ray = Paint()
      ..color = SahyakPalette.amber
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(0, -8), const Offset(0, -12), ray);
    canvas.drawLine(const Offset(-9.5, -4.5), const Offset(-12.5, -7.5), ray);
    canvas.drawLine(const Offset(9.5, -4.5), const Offset(12.5, -7.5), ray);

    canvas.drawLine(
      const Offset(-14, 5),
      const Offset(14, 5),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(-8, 9.5),
      const Offset(8, 9.5),
      Paint()
        ..color = SahyakPalette.slateMuted
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #02: Afternoon Slot — zenith solar disc with 8 cardinal & diagonal rays.
class AfternoonSlotPainter extends CustomPainter {
  const AfternoonSlotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    canvas.drawCircle(Offset.zero, 6.5, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawCircle(
      Offset.zero,
      6.5,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    final cardinal = Paint()
      ..color = SahyakPalette.slateDark
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(0, -10), const Offset(0, -13), cardinal);
    canvas.drawLine(const Offset(0, 10), const Offset(0, 13), cardinal);
    canvas.drawLine(const Offset(-10, 0), const Offset(-13, 0), cardinal);
    canvas.drawLine(const Offset(10, 0), const Offset(13, 0), cardinal);

    final diag = Paint()
      ..color = SahyakPalette.amber
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-7.5, -7.5), const Offset(-9.5, -9.5), diag);
    canvas.drawLine(const Offset(7.5, -7.5), const Offset(9.5, -9.5), diag);
    canvas.drawLine(const Offset(-7.5, 7.5), const Offset(-9.5, 9.5), diag);
    canvas.drawLine(const Offset(7.5, 7.5), const Offset(9.5, 9.5), diag);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #03: Evening Slot — twilight crescent with warm amber horizon line.
class EveningSlotPainter extends CustomPainter {
  const EveningSlotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: const Offset(-1, -2), radius: 9)),
      Path()..addOval(Rect.fromCircle(center: const Offset(4.5, -6), radius: 7.2)),
    );
    canvas.drawPath(
      moon,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SahyakPalette.slateMid, Color(0xFF0F172A)],
        ).createShader(const Rect.fromLTWH(-10, -11, 20, 20)),
    );
    canvas.drawCircle(const Offset(7, -8), 1.8, Paint()..color = SahyakPalette.amber);
    canvas.drawLine(
      const Offset(-13, 8.5),
      const Offset(13, 8.5),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #04: Arrival Window — precision dial with bold 2-hour amber arc.
class ArrivalWindowPainter extends CustomPainter {
  const ArrivalWindowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    canvas.drawCircle(Offset.zero, 11.5, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset.zero,
      11.5,
      Paint()
        ..color = const Color(0xFFCBD5E1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: 11.5),
      -math.pi / 2,
      math.pi / 2,
      false,
      Paint()
        ..shader = SahyakPalette.amberShader()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0
        ..strokeCap = StrokeCap.round,
    );
    final hands = Path()
      ..moveTo(0, -6)
      ..lineTo(0, 0)
      ..lineTo(5, 3);
    canvas.drawPath(
      hands,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(Offset.zero, 2.1, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #05: Auto Dispatch — dashed emerald radar locking onto specialist core.
class AutoDispatchPainter extends CustomPainter {
  const AutoDispatchPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final dashPaint = Paint()
      ..color = SahyakPalette.emeraldBright
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 8; i++) {
      final start = (i * math.pi / 4) + 0.08;
      canvas.drawArc(
        Rect.fromCircle(center: Offset.zero, radius: 12),
        start,
        math.pi / 6,
        false,
        dashPaint,
      );
    }

    canvas.drawCircle(Offset.zero, 6, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset.zero,
      6,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(Offset.zero, 2.4, Paint()..color = SahyakPalette.amber);

    final tick = Paint()
      ..color = SahyakPalette.emeraldDark
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(0, -14), const Offset(0, -9), tick);
    canvas.drawLine(const Offset(14, 0), const Offset(9, 0), tick);

    const badge = Offset(9.5, -9.5);
    canvas.drawCircle(badge, 3.6, Paint()..color = SahyakPalette.emeraldBright);
    canvas.drawCircle(
      badge,
      3.6,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #06: Pay After Service — UPI QR frame + docked emerald checkmark seal.
class PayAfterServicePainter extends CustomPainter {
  const PayAfterServicePainter();

  void _corner(Canvas canvas, List<Offset> pts, Paint paint) {
    final p = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (final pt in pts.skip(1)) {
      p.lineTo(pt.dx, pt.dy);
    }
    canvas.drawPath(p, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final bracket = Paint()
      ..color = SahyakPalette.slateDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    _corner(canvas, const [Offset(-11, -5), Offset(-11, -11), Offset(-5, -11)], bracket);
    _corner(canvas, const [Offset(5, -11), Offset(11, -11), Offset(11, -5)], bracket);
    _corner(canvas, const [Offset(-11, 5), Offset(-11, 11), Offset(-5, 11)], bracket);

    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-6.5, -6.5, 4.5, 4.5), const Radius.circular(1)),
      Paint()..color = SahyakPalette.amber,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(1.5, -6.5, 4.5, 4.5), const Radius.circular(1)),
      Paint()..color = SahyakPalette.slateDark,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-6.5, 1.5, 4.5, 4.5), const Radius.circular(1)),
      Paint()..color = SahyakPalette.slateDark,
    );

    const badge = Offset(9, 8.5);
    canvas.drawCircle(badge, 5.8, Paint()..color = SahyakPalette.emerald);
    canvas.drawCircle(
      badge,
      5.8,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    final check = Path()
      ..moveTo(6.5, 8.5)
      ..lineTo(8.3, 10.3)
      ..lineTo(11.5, 6.8);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #07: Pay Online Now — slate digital card with amber stripe and emerald spark.
class PayOnlineNowPainter extends CustomPainter {
  const PayOnlineNowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-12, -8.5, 24, 17),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(card, Paint()..color = Colors.white);
    canvas.drawRRect(
      card,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9,
    );
    canvas.drawLine(
      const Offset(-12, -2.5),
      const Offset(12, -2.5),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 2.4,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-8, 2, 6, 3), const Radius.circular(1)),
      Paint()..color = SahyakPalette.slateMuted,
    );
    final bolt = Path()
      ..moveTo(5, 0)
      ..lineTo(1, 5)
      ..lineTo(4.5, 5)
      ..lineTo(3.5, 9)
      ..lineTo(8, 4)
      ..lineTo(4.5, 4)
      ..close();
    canvas.drawPath(bolt, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #08: Edit Checkout — drafting stylus over baseline inside soft squircle.
class EditCheckoutPainter extends CustomPainter {
  const EditCheckoutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final bg = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-14, -14, 28, 28),
      const Radius.circular(8),
    );
    canvas.drawRRect(bg, Paint()..color = SahyakPalette.creamLight);
    canvas.drawRRect(
      bg,
      Paint()
        ..color = const Color(0xFFFDE68A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    final stylus = Path()
      ..moveTo(5, -9)
      ..lineTo(9, -5)
      ..lineTo(-2, 6)
      ..lineTo(-7, 8)
      ..lineTo(-5, 3)
      ..close();
    canvas.drawPath(stylus, Paint()..color = SahyakPalette.cream);
    canvas.drawPath(
      stylus,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawLine(
      const Offset(1.5, -5.5),
      const Offset(5.5, -1.5),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 1.6,
    );
    canvas.drawLine(
      const Offset(-8, 10.5),
      const Offset(8, 10.5),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
