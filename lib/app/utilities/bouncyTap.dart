import 'package:flutter/cupertino.dart';

class BouncyTap extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Duration duration;

  const BouncyTap({
    super.key,
    required this.child,
    required this.onTap,
    this.duration = const Duration(milliseconds: 120),
  });

  @override
  State<BouncyTap> createState() => _BouncyTapState();
}

class _BouncyTapState extends State<BouncyTap> {
  double _scale = 1.0;

  void _tapDown(_) {
    setState(() => _scale = 0.94);
  }

  Future<void> _tapUp(_) async {
    // 🔑 Allow at least ONE frame to render the shrink
    await Future.delayed(const Duration(milliseconds: 40));

    if (!mounted) return;

    setState(() => _scale = 1.0);
    widget.onTap();
  }

  void _tapCancel() {
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: _tapDown,
      onTapUp: _tapUp,
      onTapCancel: _tapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: widget.duration,
        curve: Curves.easeOutBack,
        child: widget.child,
      ),
    );
  }
}
