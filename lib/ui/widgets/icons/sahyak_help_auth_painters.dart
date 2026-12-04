import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #09: Account Topic — homeowner ID card badge (`HelpTopicsScreen`).
class AccountTopicPainter extends CustomPainter {
  const AccountTopicPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-13, -9, 26, 18),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(card, Paint()..color = Colors.white);
    canvas.drawRRect(
      card,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    canvas.drawCircle(const Offset(-5.5, -1.5), 2.8, Paint()..color = SahyakPalette.amber);
    final shoulders = Path()
      ..moveTo(-9.5, 5.5)
      ..cubicTo(-8.5, 2.5, -2.5, 2.5, -1.5, 5.5);
    canvas.drawPath(
      shoulders,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );

    final line = Paint()
      ..color = SahyakPalette.slateMuted
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(2, -3), const Offset(9, -3), line);
    canvas.drawLine(const Offset(2, 2.5), const Offset(7.5, 2.5), line);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #10: Getting Started — open Sahyak guidebook with amber bookmark ribbon.
class GettingStartedPainter extends CustomPainter {
  const GettingStartedPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final book = Path()
      ..moveTo(-12, -8)
      ..cubicTo(-6, -10, -2, -9, 0, -6)
      ..cubicTo(2, -9, 6, -10, 12, -8)
      ..lineTo(12, 9)
      ..cubicTo(6, 7, 2, 8, 0, 11)
      ..cubicTo(-2, 8, -6, 7, -12, 9)
      ..close();
    canvas.drawPath(book, Paint()..color = Colors.white);
    canvas.drawPath(
      book,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawLine(
      const Offset(0, -6),
      const Offset(0, 11),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 1.6,
    );

    final ribbon = Path()
      ..moveTo(4, -8.5)
      ..lineTo(8, -8.5)
      ..lineTo(8, 0)
      ..lineTo(6, -2)
      ..lineTo(4, 0)
      ..close();
    canvas.drawPath(ribbon, Paint()..shader = SahyakPalette.amberShader());
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #11: Safety Helpline — white shield-phone + pulse arc inside emerald helpline pill.
class SafetyHelplinePainter extends CustomPainter {
  final bool inverted;
  const SafetyHelplinePainter({this.inverted = true});

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final shield = Path()
      ..moveTo(-2, -13)
      ..lineTo(9, -8.5)
      ..lineTo(9, 0.5)
      ..cubicTo(9, 7.5, -2, 12.5, -2, 13)
      ..cubicTo(-2, 12.5, -13, 7.5, -13, 0.5)
      ..lineTo(-13, -8.5)
      ..close();

    canvas.drawPath(
      shield,
      inverted
          ? (Paint()..color = Colors.white)
          : (Paint()
            ..shader = const LinearGradient(
              colors: [SahyakPalette.emeraldBright, SahyakPalette.emeraldDark],
            ).createShader(const Rect.fromLTWH(-13, -13, 22, 26))),
    );

    final handset = Path()
      ..moveTo(-5.5, -3.5)
      ..cubicTo(-5.5, 2, -1, 5.5, 3, 5.5)
      ..lineTo(4.5, 3.5)
      ..lineTo(1.5, 1.5)
      ..lineTo(0, 2.5)
      ..cubicTo(-1.5, 1.5, -2.5, 0, -3, -1.5)
      ..lineTo(-2, -3)
      ..lineTo(-4, -5.5)
      ..close();
    canvas.drawPath(handset, Paint()..color = inverted ? SahyakPalette.emeraldDark : Colors.white);

    canvas.drawArc(
      const Rect.fromLTWH(5, -7, 8, 10),
      -math.pi * 0.35,
      math.pi * 0.7,
      false,
      Paint()
        ..color = inverted ? SahyakPalette.creamLight : SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant SafetyHelplinePainter old) => old.inverted != inverted;
}

/// Tile #12: Dispatch Desk — operations headset with emerald earcups and amber mic dot.
class DispatchDeskPainter extends CustomPainter {
  final bool onDark;
  const DispatchDeskPainter({this.onDark = true});

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final bandColor = onDark ? SahyakPalette.amberBright : SahyakPalette.slateDark;
    final earFill = SahyakPalette.emeraldBright;

    canvas.drawArc(
      Rect.fromCircle(center: const Offset(0, 1), radius: 10),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = bandColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.1
        ..strokeCap = StrokeCap.round,
    );

    for (final leftX in const [-13.0, 8.0]) {
      final cup = RRect.fromRectAndRadius(
        Rect.fromLTWH(leftX, 0, 5, 8),
        const Radius.circular(2),
      );
      canvas.drawRRect(cup, Paint()..color = earFill);
      canvas.drawRRect(
        cup,
        Paint()
          ..color = onDark ? Colors.white : SahyakPalette.slateDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }

    final boom = Path()
      ..moveTo(10, 8)
      ..cubicTo(10, 11.5, 6, 12, 2, 12);
    canvas.drawPath(
      boom,
      Paint()
        ..color = bandColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(0, 12), 2.3, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant DispatchDeskPainter old) => old.onDark != onDark;
}
