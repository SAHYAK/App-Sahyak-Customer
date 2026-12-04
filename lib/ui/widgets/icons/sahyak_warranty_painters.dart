import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #13: WhatsApp Chat — emerald speech bubble with double verification checks.
class WhatsAppChatPainter extends CustomPainter {
  const WhatsAppChatPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final bubble = Path()
      ..moveTo(0, -11)
      ..cubicTo(6.5, -11, 11.5, -6, 11.5, 0)
      ..cubicTo(11.5, 6, 6.5, 11, 0, 11)
      ..cubicTo(-2.2, 11, -4.3, 10.4, -6, 9.3)
      ..lineTo(-11.5, 11)
      ..lineTo(-9.8, 5.8)
      ..cubicTo(-10.9, 4.1, -11.5, 2.1, -11.5, 0)
      ..cubicTo(-11.5, -6, -6.5, -11, 0, -11)
      ..close();
    canvas.drawPath(bubble, Paint()..color = Colors.white);
    canvas.drawPath(
      bubble,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeJoin = StrokeJoin.round,
    );

    final firstTick = Path()
      ..moveTo(-5, 0.5)
      ..lineTo(-2, 3.5)
      ..lineTo(3.5, -2.5);
    canvas.drawPath(
      firstTick,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final secondTick = Path()
      ..moveTo(0.5, 3.5)
      ..lineTo(6, -2.5);
    canvas.drawPath(
      secondTick,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #14: GST Tax Invoice — serrated tax receipt with amber header & emerald seal.
class GstTaxInvoicePainter extends CustomPainter {
  const GstTaxInvoicePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final receipt = Path()
      ..moveTo(-9, -12)
      ..lineTo(9, -12)
      ..lineTo(9, 11)
      ..lineTo(6, 8.5)
      ..lineTo(3, 11)
      ..lineTo(0, 8.5)
      ..lineTo(-3, 11)
      ..lineTo(-6, 8.5)
      ..lineTo(-9, 11)
      ..close();
    canvas.drawPath(receipt, Paint()..color = Colors.white);
    canvas.drawPath(
      receipt,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawLine(
      const Offset(-5, -6),
      const Offset(5, -6),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    final linePaint = Paint()
      ..color = SahyakPalette.slateMuted
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-5, -1), const Offset(2, -1), linePaint);
    canvas.drawLine(const Offset(-5, 3.5), const Offset(5, 3.5), linePaint);
    canvas.drawCircle(const Offset(5, -1), 2.0, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #15: Rate Service — faceted golden-amber star.
class RateServicePainter extends CustomPainter {
  const RateServicePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final star = Path()
      ..moveTo(0, -12)
      ..lineTo(3.3, -4)
      ..lineTo(12, -3.5)
      ..lineTo(5.2, 2)
      ..lineTo(7.5, 10.5)
      ..lineTo(0, 6)
      ..lineTo(-7.5, 10.5)
      ..lineTo(-5.2, 2)
      ..lineTo(-12, -3.5)
      ..lineTo(-3.3, -4)
      ..close();
    canvas.drawPath(star, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawPath(
      star,
      Paint()
        ..color = SahyakPalette.amberDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(Offset.zero, 2.2, Paint()..color = SahyakPalette.creamLight);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #16: Free Rework Shield — emerald shield enclosing white circular rework arrow.
class FreeReworkShieldPainter extends CustomPainter {
  const FreeReworkShieldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final shield = Path()
      ..moveTo(0, -13)
      ..lineTo(11, -8.5)
      ..lineTo(11, 0.5)
      ..cubicTo(11, 8, 2, 12.5, 0, 13.5)
      ..cubicTo(-2, 12.5, -11, 8, -11, 0.5)
      ..lineTo(-11, -8.5)
      ..close();
    canvas.drawPath(
      shield,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SahyakPalette.emeraldBright, SahyakPalette.emeraldDark],
        ).createShader(const Rect.fromLTWH(-11, -13, 22, 27)),
    );

    canvas.drawArc(
      Rect.fromCircle(center: const Offset(-0.5, 0), radius: 5.0),
      -math.pi * 0.35,
      math.pi * 1.55,
      false,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    final arrow = Path()
      ..moveTo(0.5, -7.5)
      ..lineTo(3, -5.2)
      ..lineTo(0.2, -3.2);
    canvas.drawPath(
      arrow,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
