import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum PlaceholderShape { orb, crystal, cube }

/// PNG con flotación 3D continua (traslación + inclinación + respiración).
/// Si el archivo no existe, muestra un placeholder volumétrico con glow.
class FloatingImage extends StatefulWidget {
  const FloatingImage({
    super.key,
    required this.asset,
    required this.size,
    this.icon = Icons.blur_on_rounded,
    this.color = AppColors.violet,
    this.shape = PlaceholderShape.orb,
    this.amplitude = 9,
    this.seconds = 4,
    this.phase = 0,
  });

  final String asset;
  final double size;
  final IconData icon;
  final Color color;
  final PlaceholderShape shape;
  final double amplitude;
  final int seconds;
  final double phase;

  @override
  State<FloatingImage> createState() => _FloatingImageState();
}

class _FloatingImageState extends State<FloatingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(seconds: widget.seconds),
    value: widget.phase,
  );

  @override
  void initState() {
    super.initState();
    _c.repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final content = SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size * 0.8,
            height: size * 0.8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.28),
                  blurRadius: size * 0.4,
                  spreadRadius: size * 0.03,
                ),
              ],
            ),
          ),
          Image.asset(
            widget.asset,
            width: size,
            height: size,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
            errorBuilder: (_, __, ___) => _Placeholder(
              size: size,
              icon: widget.icon,
              color: widget.color,
              shape: widget.shape,
            ),
          ),
        ],
      ),
    );

    return AnimatedBuilder(
      animation: _c,
      child: content,
      builder: (context, child) {
        final s = Curves.easeInOutSine.transform(_c.value) * 2 - 1; // -1..1
        final tilt = Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateX(s * 0.06)
          ..rotateY(-s * 0.10);
        return Transform.translate(
          offset: Offset(0, -s * widget.amplitude),
          child: Transform.scale(
            scale: 1 + s * 0.015,
            child: Transform(
              alignment: Alignment.center,
              transform: tilt,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({
    required this.size,
    required this.icon,
    required this.color,
    required this.shape,
  });

  final double size;
  final IconData icon;
  final Color color;
  final PlaceholderShape shape;

  @override
  Widget build(BuildContext context) {
    final isOrb = shape == PlaceholderShape.orb;
    final isCrystal = shape == PlaceholderShape.crystal;
    final shellSize = isCrystal ? size * 0.6 : size * 0.74;
    final corner = isCrystal ? size * 0.14 : size * 0.22;

    final shell = Container(
      width: shellSize,
      height: shellSize,
      decoration: BoxDecoration(
        shape: isOrb ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isOrb ? null : BorderRadius.circular(corner),
        gradient: RadialGradient(
          center: const Alignment(-0.4, -0.5),
          radius: 1.0,
          colors: [
            Color.lerp(color, Colors.white, 0.45)!,
            color,
            Color.lerp(color, Colors.black, 0.6)!,
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.55),
            blurRadius: size * 0.28,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
    );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.rotate(angle: isCrystal ? 0.7854 : 0, child: shell),
          Positioned(
            top: size * 0.2,
            left: size * 0.24,
            child: Container(
              width: size * 0.26,
              height: size * 0.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                gradient: LinearGradient(colors: [
                  Colors.white.withValues(alpha: 0.5),
                  Colors.white.withValues(alpha: 0.0),
                ]),
              ),
            ),
          ),
          Icon(icon, size: size * 0.3, color: Colors.white.withValues(alpha: 0.92)),
        ],
      ),
    );
  }
}
