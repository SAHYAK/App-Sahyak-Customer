import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #05: Plumbing L-bend pipe joint + brass interior + aqua water drop.
class PlumbingTradePainter extends CustomPainter {
  const PlumbingTradePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final pipePath = Path()
      ..moveTo(-12, -6)
      ..lineTo(2, -6)
      ..cubicTo(6, -6, 9, -3, 9, 1)
      ..lineTo(9, 5);

    canvas.drawPath(
      pipePath,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      pipePath,
      Paint()
        ..color = SahyakPalette.amberBright
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );

    final flangePaint = Paint()
      ..color = SahyakPalette.slateDark
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-13, -10), const Offset(-13, -2), flangePaint);
    canvas.drawLine(const Offset(5, 6), const Offset(13, 6), flangePaint);

    final drop = Path()
      ..moveTo(9, 9)
      ..cubicTo(11.5, 12, 12, 14, 9, 15.5)
      ..cubicTo(6, 14, 6.5, 12, 9, 9)
      ..close();
    canvas.drawPath(
      drop,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SahyakPalette.waterLight, SahyakPalette.waterBlue],
        ).createShader(const Rect.fromLTWH(5, 9, 8, 7)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #06: MCB circuit breaker box enclosing amber lightning bolt & emerald top indicator.
class ElectricianTradePainter extends CustomPainter {
  const ElectricianTradePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final box = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-11, -12, 22, 24),
      const Radius.circular(4),
    );
    canvas.drawRRect(box, Paint()..color = Colors.white);
    canvas.drawRRect(
      box,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9,
    );

    final bolt = Path()
      ..moveTo(1, -8)
      ..lineTo(-6, 1)
      ..lineTo(0, 1)
      ..lineTo(-2, 9)
      ..lineTo(6, 0)
      ..lineTo(0, 0)
      ..close();
    canvas.drawPath(bolt, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawPath(
      bolt,
      Paint()
        ..color = SahyakPalette.amberDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(const Offset(0, -12), 2.1, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #07: Carpenter L-square ruler framing wooden joinery block.
class CarpenterTradePainter extends CustomPainter {
  const CarpenterTradePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final ruler = Path()
      ..moveTo(-11, -11)
      ..lineTo(11, -11)
      ..lineTo(11, -5)
      ..lineTo(-5, -5)
      ..lineTo(-5, 11)
      ..lineTo(-11, 11)
      ..close();
    canvas.drawPath(ruler, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawPath(
      ruler,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeJoin = StrokeJoin.round,
    );

    final tickPaint = Paint()
      ..color = SahyakPalette.slateDark
      ..strokeWidth = 1.5;
    canvas.drawLine(const Offset(-11, -1), const Offset(-8, -1), tickPaint);
    canvas.drawLine(const Offset(-11, 4), const Offset(-8, 4), tickPaint);

    final block = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 11, 11),
      const Radius.circular(2),
    );
    canvas.drawRRect(block, Paint()..color = Colors.white);
    canvas.drawRRect(
      block,
      Paint()
        ..color = SahyakPalette.amberDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    canvas.drawCircle(const Offset(5.5, 5.5), 2.0, Paint()..color = SahyakPalette.amber);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #08: Staggered brick courses with amber center keystone brick.
class MasonryTradePainter extends CustomPainter {
  const MasonryTradePainter();

  void _brick(Canvas canvas, Rect rect, Color fill, {Shader? shader}) {
    final rr = RRect.fromRectAndRadius(rect, const Radius.circular(1.2));
    canvas.drawRRect(rr, shader != null ? (Paint()..shader = shader) : (Paint()..color = fill));
    canvas.drawRRect(
      rr,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    _brick(canvas, const Rect.fromLTWH(-12, -10, 11, 6), SahyakPalette.cream);
    _brick(canvas, const Rect.fromLTWH(1, -10, 11, 6), Colors.white);
    _brick(
      canvas,
      const Rect.fromLTWH(-7, -2, 14, 6),
      SahyakPalette.amber,
      shader: SahyakPalette.amberShader(),
    );
    _brick(canvas, const Rect.fromLTWH(-12, 6, 11, 6), Colors.white);
    _brick(canvas, const Rect.fromLTWH(1, 6, 11, 6), SahyakPalette.cream);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #15: Diagnostic Inspection Lens (`Site Inspection`).
class SiteInspectionPainter extends CustomPainter {
  const SiteInspectionPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    canvas.drawCircle(const Offset(-2, -2), 9.5, Paint()..color = Colors.white);
    canvas.drawCircle(
      const Offset(-2, -2),
      9.5,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
    canvas.drawLine(
      const Offset(5, 5),
      const Offset(12, 12),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 2.8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(-2, -2), 4.5, Paint()..color = SahyakPalette.cream);
    canvas.drawCircle(
      const Offset(-2, -2),
      4.5,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawCircle(const Offset(-2, -2), 1.8, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #16: Warm amber popular service flame (Trending Searches).
class PopularServiceFlamePainter extends CustomPainter {
  const PopularServiceFlamePainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final outerFlame = Path()
      ..moveTo(0, -12)
      ..cubicTo(6, -5, 9, 1, 9, 5.5)
      ..cubicTo(9, 10.5, 5, 13, 0, 13)
      ..cubicTo(-5, 13, -9, 10.5, -9, 5.5)
      ..cubicTo(-9, 1, -4, -4, 0, -12)
      ..close();
    canvas.drawPath(outerFlame, Paint()..shader = SahyakPalette.amberShader());

    final innerFlame = Path()
      ..moveTo(0, -2)
      ..cubicTo(3, 2, 4, 5, 4, 7.5)
      ..cubicTo(4, 10, 2.2, 11.5, 0, 11.5)
      ..cubicTo(-2.2, 11.5, -4, 10, -4, 7.5)
      ..cubicTo(-4, 5, -3, 2, 0, -2)
      ..close();
    canvas.drawPath(innerFlame, Paint()..color = SahyakPalette.creamLight);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
