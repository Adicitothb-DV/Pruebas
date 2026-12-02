import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Icono volumétrico: gradiente multicapa, brillo superior y sombras de color.
class Icon3D extends StatelessWidget {
  const Icon3D({
    super.key,
    required this.icon,
    required this.color,
    this.size = 52,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final hsl = HSLColor.fromColor(color);
    final light = hsl
        .withLightness((hsl.lightness + 0.18).clamp(0.0, 1.0).toDouble())
        .toColor();
    final dark = hsl
        .withLightness((hsl.lightness - 0.12).clamp(0.0, 1.0).toDouble())
        .toColor();
    final r = size * 0.32;
    final fg = color.computeLuminance() > 0.4 ? AppColors.bg : AppColors.text;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, color, dark],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.45),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 2,
            left: 2,
            right: 2,
            height: size * 0.46,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(r - 2),
                  bottom: Radius.circular(size * 0.5),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.42),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Icon(
            icon,
            size: size * 0.46,
            color: fg,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.25),
                offset: const Offset(0, 1.5),
                blurRadius: 2,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
