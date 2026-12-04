import 'package:flutter/material.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';

/// Tile #01: Parents Bungalow — pitched-roof warm bungalow with amber heart core.
class ParentsBungalowPainter extends CustomPainter {
  const ParentsBungalowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final body = Path()
      ..moveTo(-10, -1)
      ..lineTo(-10, 11)
      ..lineTo(10, 11)
      ..lineTo(10, -1)
      ..close();
    canvas.drawPath(body, Paint()..color = SahyakPalette.cream);
    canvas.drawPath(
      body,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round,
    );

    final roof = Path()
      ..moveTo(-13, 0)
      ..lineTo(0, -11)
      ..lineTo(13, 0);
    canvas.drawPath(
      roof,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawLine(
      const Offset(-14, 11),
      const Offset(14, 11),
      Paint()
        ..color = SahyakPalette.amber
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    final heart = Path()
      ..moveTo(0, 1.5)
      ..cubicTo(-1.5, -1.5, -5, -1.0, -5, 2.0)
      ..cubicTo(-5, 4.7, 0, 7.5, 0, 7.5)
      ..cubicTo(0, 7.5, 5, 4.7, 5, 2.0)
      ..cubicTo(5, -1.0, 1.5, -1.5, 0, 1.5)
      ..close();
    canvas.drawPath(heart, Paint()..shader = SahyakPalette.amberShader());
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #02: Office / Clinic — commercial shopfront with amber awning and window.
class OfficeClinicPainter extends CustomPainter {
  const OfficeClinicPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final building = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-11, -4, 22, 15),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(building, Paint()..color = Colors.white);
    canvas.drawRRect(
      building,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    final awning = Path()
      ..moveTo(-13, -4)
      ..lineTo(-10, -11)
      ..lineTo(10, -11)
      ..lineTo(13, -4)
      ..close();
    canvas.drawPath(awning, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawPath(
      awning,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round,
    );

    final door = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-7.5, 1, 6.5, 10),
      const Radius.circular(1),
    );
    canvas.drawRRect(door, Paint()..color = SahyakPalette.cream);
    canvas.drawRRect(
      door,
      Paint()
        ..color = SahyakPalette.amberDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    final window = RRect.fromRectAndRadius(
      const Rect.fromLTWH(2, 1, 5.5, 5.5),
      const Radius.circular(1),
    );
    canvas.drawRRect(window, Paint()..color = const Color(0xFFE0F2FE));
    canvas.drawRRect(
      window,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #03: Add New Address Pin — crisp white teardrop pin with obsidian `+` badge.
class AddAddressPinPainter extends CustomPainter {
  const AddAddressPinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);

    final pin = Path()
      ..moveTo(-2, -13)
      ..cubicTo(4.5, -13, 9, -8.5, 9, -2.5)
      ..cubicTo(9, 4, -2, 12.5, -2, 12.5)
      ..cubicTo(-2, 12.5, -13, 4, -13, -2.5)
      ..cubicTo(-13, -8.5, -8.5, -13, -2, -13)
      ..close();
    canvas.drawPath(pin, Paint()..color = Colors.white);
    canvas.drawCircle(const Offset(-2, -3), 3.5, Paint()..color = SahyakPalette.amber);

    const badge = Offset(9.5, -9.5);
    canvas.drawCircle(badge, 5.8, Paint()..color = SahyakPalette.slateDark);
    canvas.drawCircle(
      badge,
      5.8,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    final plus = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(9.5, -12.2), const Offset(9.5, -6.8), plus);
    canvas.drawLine(const Offset(6.8, -9.5), const Offset(12.2, -9.5), plus);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #04: Help and Safety — lifebuoy support crest (`#1E293B`, `#D97706`, `#059669`).
class HelpSafetyPainter extends CustomPainter {
  const HelpSafetyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    canvas.drawCircle(Offset.zero, 12, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset.zero,
      12,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(Offset.zero, 6, Paint()..color = SahyakPalette.cream);
    canvas.drawCircle(
      Offset.zero,
      6,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    final spoke = Paint()
      ..color = SahyakPalette.amber
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-8.5, -8.5), const Offset(-4.2, -4.2), spoke);
    canvas.drawLine(const Offset(8.5, -8.5), const Offset(4.2, -4.2), spoke);
    canvas.drawLine(const Offset(-8.5, 8.5), const Offset(-4.2, 4.2), spoke);
    canvas.drawLine(const Offset(8.5, 8.5), const Offset(4.2, 4.2), spoke);
    canvas.drawCircle(Offset.zero, 2.2, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #05: Share Sahyak App — amber home hub radiating to neighbor nodes.
class ShareAppHubPainter extends CustomPainter {
  const ShareAppHubPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final link = Paint()
      ..color = SahyakPalette.slateDark
      ..strokeWidth = 1.8;
    canvas.drawLine(const Offset(-6, 1), const Offset(7, -7), link);
    canvas.drawLine(const Offset(-6, 1), const Offset(7, 9), link);

    canvas.drawCircle(const Offset(-6, 1), 5, Paint()..shader = SahyakPalette.amberShader());
    canvas.drawCircle(
      const Offset(-6, 1),
      5,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    canvas.drawCircle(const Offset(7, -7), 4, Paint()..color = Colors.white);
    canvas.drawCircle(
      const Offset(7, -7),
      4,
      Paint()
        ..color = SahyakPalette.emerald
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    canvas.drawCircle(const Offset(7, 9), 4, Paint()..color = Colors.white);
    canvas.drawCircle(
      const Offset(7, 9),
      4,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #06: Share Link CTA — crisp white share tray with upward launch arrow.
class ShareLinkTrayPainter extends CustomPainter {
  const ShareLinkTrayPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final tray = Path()
      ..moveTo(-10, -2)
      ..lineTo(-10, 8)
      ..quadraticBezierTo(-10, 11, -7, 11)
      ..lineTo(7, 11)
      ..quadraticBezierTo(10, 11, 10, 8)
      ..lineTo(10, -2);
    canvas.drawPath(tray, p);
    canvas.drawLine(const Offset(0, 4), const Offset(0, -11), p);
    final head = Path()
      ..moveTo(-5, -6)
      ..lineTo(0, -11)
      ..lineTo(5, -6);
    canvas.drawPath(head, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #07: Copy Store Link — interlocking slate & amber link capsules with emerald dot.
class CopyStoreLinkPainter extends CustomPainter {
  const CopyStoreLinkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final left = Path()
      ..moveTo(-3, -5)
      ..lineTo(-8, -5)
      ..cubicTo(-11.5, -5, -13, -2.5, -13, 0)
      ..cubicTo(-13, 2.5, -11.5, 5, -8, 5)
      ..lineTo(-3, 5);
    canvas.drawPath(
      left,
      Paint()
        ..color = SahyakPalette.slateDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    final right = Path()
      ..moveTo(3, -5)
      ..lineTo(8, -5)
      ..cubicTo(11.5, -5, 13, -2.5, 13, 0)
      ..cubicTo(13, 2.5, 11.5, 5, 8, 5)
      ..lineTo(3, 5);
    canvas.drawPath(
      right,
      Paint()
        ..color = SahyakPalette.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawLine(
      const Offset(-6, 0),
      const Offset(6, 0),
      Paint()
        ..color = SahyakPalette.slateDark
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(10, -9), 3.0, Paint()..color = SahyakPalette.emerald);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Tile #08: Log Out — crimson architectural threshold with outward arrow.
class LogOutThresholdPainter extends CustomPainter {
  const LogOutThresholdPainter();

  @override
  void paint(Canvas canvas, Size size) {
    SahyakPalette.prepare(canvas, size);
    final frame = Path()
      ..moveTo(1, -11)
      ..lineTo(-8, -11)
      ..quadraticBezierTo(-11, -11, -11, -8)
      ..lineTo(-11, 8)
      ..quadraticBezierTo(-11, 11, -8, 11)
      ..lineTo(1, 11);
    canvas.drawPath(
      frame,
      Paint()
        ..color = const Color(0xFF991B1B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    final arrow = Paint()
      ..color = const Color(0xFFDC2626)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawLine(const Offset(-3, 0), const Offset(11, 0), arrow);
    final tip = Path()
      ..moveTo(6, -5)
      ..lineTo(11, 0)
      ..lineTo(6, 5);
    canvas.drawPath(tip, arrow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
