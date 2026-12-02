import 'package:flutter/material.dart';

/// Entrada escalonada: fade + desplazamiento con retraso configurable.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.from = const Offset(0, 18),
  });

  final Widget child;
  final int delayMs;
  final Offset from;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _a;

  @override
  void initState() {
    super.initState();
    final total = 650 + widget.delayMs;
    _c = AnimationController(vsync: this, duration: Duration(milliseconds: total));
    _a = CurvedAnimation(
      parent: _c,
      curve: Interval(widget.delayMs / total, 1.0, curve: Curves.easeOutCubic),
    );
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _a,
      child: widget.child,
      builder: (context, child) {
        final v = _a.value;
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(widget.from.dx * (1 - v), widget.from.dy * (1 - v)),
            child: child,
          ),
        );
      },
    );
  }
}
