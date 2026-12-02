import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// TabBar personalizada: el indicador sigue el PageView en tiempo real.
class NeoTabBar extends StatelessWidget {
  const NeoTabBar({
    super.key,
    required this.controller,
    required this.current,
    required this.labels,
    required this.icons,
    required this.onTap,
  });

  final PageController controller;
  final int current;
  final List<String> labels;
  final List<IconData> icons;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final n = labels.length;
    return Container(
      height: 64,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.hairline),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          double page = current.toDouble();
          if (controller.hasClients && controller.position.haveDimensions) {
            page = controller.page ?? page;
          }
          return Stack(
            children: [
              Align(
                alignment: Alignment(-1 + 2 * page / (n - 1), 0),
                child: FractionallySizedBox(
                  widthFactor: 1 / n,
                  heightFactor: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(19),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFDDFB94),
                          AppColors.accent,
                          Color(0xFFAEDB52),
                        ],
                      ),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.4),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < n; i++)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onTap(i),
                        child: _Item(
                          icon: icons[i],
                          label: labels[i],
                          closeness:
                              1 - (page - i).abs().clamp(0.0, 1.0).toDouble(),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.icon, required this.label, required this.closeness});

  final IconData icon;
  final String label;
  final double closeness;

  @override
  Widget build(BuildContext context) {
    final color = Color.lerp(AppColors.muted, AppColors.bg, closeness)!;
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 19, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
