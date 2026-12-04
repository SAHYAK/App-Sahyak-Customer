import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #13: Sahyak Brand Mark — white architectural shield enclosing precision wrench-pillar core.
class BrandMarkPainter extends CustomPainter {
  const BrandMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final shield = Path()
      ..moveTo(0, -13)
      ..lineTo(13, -3)
      ..lineTo(13, 5)
      ..cubicTo(13, 10.5, 2, 13.5, 0, 14)
      ..cubicTo(-2, 13.5, -13, 10.5, -13, 5)
      ..lineTo(-13, -3)
      ..close();
    canvas.drawPath(shield, Paint()..color = Colors.white.withAlpha(46));
    canvas.drawPath(
      shield,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeJoin = StrokeJoin.round,
    );

    final core = Path()
      ..addOval(Rect.fromCircle(center: const Offset(0, -4.5), radius: 3.8));
    canvas.drawPath(core, Paint()..color = Colors.white);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-2.1, -1.5, 4.2, 10.0), const Radius.circular(1.8)),
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(const Offset(0, -4.5), 1.6, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #14: Sign In Hero Crest — amber homeowner ring with docked slate keyhole medallion.
class SignInHeroCrestPainter extends CustomPainter {
  const SignInHeroCrestPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    canvas.drawCircle(const Offset(-2, -1), 11, Paint()..color = Colors.white);
    canvas.drawCircle(
      const Offset(-2, -1),
      11,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
    canvas.drawCircle(const Offset(-2, -4.5), 3.4, Paint()..color = SahyakPalette.slateDark);

    final shoulders = Path()
      ..moveTo(-8, 6.5)
      ..cubicTo(-6.5, 2, 2.5, 2, 4, 6.5);
    canvas.drawPath(
      shoulders,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );

    const badge = Offset(10, 8);
    canvas.drawCircle(badge, 6, Paint()..color = SahyakPalette.slateDark);
    canvas.drawCircle(
      badge,
      6,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawCircle(const Offset(10, 6.8), 1.6, Paint()..color = SahyakPalette.amberBright);
    canvas.drawLine(
      const Offset(10, 8.4),
      const Offset(10, 11),
      Paint()
        ..color = SahyakPalette.amberBright
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #15: Private SMS OTP — smartphone enclosing emerald security padlock.
class PrivateSmsOtpPainter extends CustomPainter {
  const PrivateSmsOtpPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final phone = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-8, -12, 16, 24),
      const Radius.circular(3),
    );
    canvas.drawRRect(phone, Paint()..color = Colors.white);
    canvas.drawRRect(
      phone,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawLine(
      const Offset(-2.5, 8.5),
      const Offset(2.5, 8.5),
      Paint()
        ..color = SahyakPalette.slateMuted
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    final shackle = Path()
      ..moveTo(-2.2, -2)
      ..cubicTo(-2.2, -6.5, 2.2, -6.5, 2.2, -4.5)
      ..lineTo(2.2, -2);
    canvas.drawPath(
      shackle,
      Paint()
        ..color = SahyakPalette.emeraldDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-4, -2, 8, 6.5), const Radius.circular(1.5)),
      Paint()..color = SahyakPalette.emerald,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #16: Payment Wallet — multi-mode slate wallet with amber clasp (`HelpTopicsScreen`).
class PaymentWalletPainter extends CustomPainter {
  const PaymentWalletPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final flap = Path()
      ..moveTo(-9, -8)
      ..lineTo(6, -12)
      ..lineTo(9, -8)
      ..close();
    canvas.drawPath(flap, Paint()..color = SahyakPalette.cream);
    canvas.drawPath(
      flap,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round,
    );

    final body = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-12, -8, 24, 17),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(body, Paint()..color = Colors.white);
    canvas.drawRRect(
      body,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    final clasp = RRect.fromRectAndRadius(
      const Rect.fromLTWH(4, -2, 9, 6),
      const Radius.circular(2),
    );
    canvas.drawRRect(clasp, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawRRect(
      clasp,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawCircle(const Offset(7.5, 1), 1.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
