import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';

/// Celebratory full-screen confirmation moment adapted from KrishiYug's SavedMoment.
/// Plays curated `saved.mp3` + ripple impact haptics, then resolves automatically (or on tap).
Future<void> showBookingConfirmedMoment(
  BuildContext context, {
  required String title,
  required String subtitle,
}) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierDismissible: false,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, _, _) =>
          _BookingConfirmedOverlay(title: title, subtitle: subtitle),
      transitionsBuilder: (_, anim, _, child) =>
          FadeTransition(opacity: anim, child: child),
    ),
  );
}

class _BookingConfirmedOverlay extends StatefulWidget {
  const _BookingConfirmedOverlay({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  State<_BookingConfirmedOverlay> createState() =>
      _BookingConfirmedOverlayState();
}

class _BookingConfirmedOverlayState extends State<_BookingConfirmedOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1750),
  );
  Timer? _impactTimer;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    SahyakFeel.play(SahyakCue.saved);
    _impactTimer = Timer(const Duration(milliseconds: 240), () {
      if (mounted) SahyakFeel.success();
    });
    _controller.forward().whenComplete(_close);
  }

  void _close() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _impactTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  double _seg(double t, double a, double b, [Curve curve = Curves.linear]) =>
      curve.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTap: _close,
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.obsidian.withAlpha(242),
                (AppTheme.isBlue
                        ? AppTheme.primaryDeep
                        : AppTheme.isBlack
                            ? const Color(0xFF18181B)
                            : const Color(0xFF064E3B))
                    .withAlpha(242),
              ],
            ),
          ),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final v = still ? 1.0 : _controller.value;
              final badge = _seg(v, 0.14, 0.42, Curves.elasticOut);
              final textFade = _seg(v, 0.24, 0.44, Curves.easeOutCubic);
              return Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _ConfirmRipplePainter(v)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.scale(
                        scale: badge,
                        child: Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.verifiedGreen.withAlpha(110),
                                blurRadius: 24,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 58,
                            color: AppTheme.verifiedGreenDark,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Opacity(
                        opacity: textFade,
                        child: Transform.translate(
                          offset: Offset(0, 14 * (1 - textFade)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 28),
                            child: Column(
                              children: [
                                Text(
                                  widget.title,
                                  textAlign: TextAlign.center,
                                  style: AppTheme.display(
                                    size: 24,
                                    weight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withAlpha(22),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withAlpha(45),
                                    ),
                                  ),
                                  child: Text(
                                    widget.subtitle,
                                    textAlign: TextAlign.center,
                                    style: AppTheme.body(
                                      size: 13.5,
                                      weight: FontWeight.w600,
                                      color: Colors.white.withAlpha(235),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ConfirmRipplePainter extends CustomPainter {
  _ConfirmRipplePainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2 - 48);
    if (t < 0.14) {
      final f = Curves.easeInQuad.transform(t / 0.14);
      final y = -36 + (c.dy + 36) * f;
      canvas.drawCircle(
        Offset(c.dx, y),
        14,
        Paint()..color = AppTheme.primary,
      );
      return;
    }
    for (var i = 0; i < 3; i++) {
      final start = 0.14 + i * 0.10;
      final p = ((t - start) / 0.52).clamp(0.0, 1.0);
      if (p <= 0) continue;
      final radius =
          24 + math.min(size.width, size.height) * 0.5 * Curves.easeOutCubic.transform(p);
      final color = i == 0 ? AppTheme.primary : AppTheme.verifiedGreen;
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.5 * (1 - p) + 1
          ..color = color.withAlpha((165 * (1 - p)).round()),
      );
    }
  }

  @override
  bool shouldRepaint(_ConfirmRipplePainter old) => old.t != t;
}
