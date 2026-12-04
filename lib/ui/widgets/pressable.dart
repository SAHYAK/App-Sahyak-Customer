import 'package:flutter/material.dart';

/// Physical spring press wrapper: sinks slightly on press and bounces back on release.
class Pressable extends StatefulWidget {
  const Pressable({super.key, required this.child, this.scale = 0.965});

  final Widget child;
  final double scale;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Listener(
      onPointerDown: (_) => _set(true),
      onPointerUp: (_) => _set(false),
      onPointerCancel: (_) => _set(false),
      child: AnimatedScale(
        scale: (_down && !still) ? widget.scale : 1.0,
        duration: Duration(milliseconds: _down ? 65 : 220),
        curve: _down ? Curves.easeOut : Curves.elasticOut,
        child: widget.child,
      ),
    );
  }
}
