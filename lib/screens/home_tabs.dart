import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/floating_image.dart';
import '../widgets/glass_card.dart';
import '../widgets/icon_3d.dart';
import '../widgets/reveal.dart';

class _TabScroll extends StatelessWidget {
  const _TabScroll({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 40),
      children: children,
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Text(text, style: AppText.tag(color: AppColors.text, size: 9.5)),
    );
  }
}

// ───────────────────────── RESUMEN ─────────────────────────

class SummaryTab extends StatelessWidget {
  const SummaryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return _TabScroll(
      children: [
        const Reveal(child: _FocusCard()),
        const SizedBox(height: 14),
        Reveal(
          delayMs: 90,
          child: Row(
            children: const [
              Expanded(
                child: _StatCard(
                  icon: Icons.bolt_rounded,
                  color: AppColors.accent,
                  value: '24',
                  label: 'TAREAS',
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: _StatCard(
                  icon: Icons.auto_awesome_rounded,
                  color: AppColors.violet,
                  value: '138',
                  label: 'IDEAS',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Reveal(delayMs: 180, child: _WeekChart()),
      ],
    );
  }
}

class _FocusCard extends StatelessWidget {
  const _FocusCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glow: AppColors.violet,
      padding: const EdgeInsets.fromLTRB(22, 22, 8, 22),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ÍNDICE DE FOCO', style: AppText.tag()),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('87', style: AppText.display(76, color: AppColors.accent)),
                    Text('%', style: AppText.display(28)),
                  ],
                ),
                const SizedBox(height: 10),
                const _Chip(text: '+12% ESTA SEMANA', color: AppColors.ok),
              ],
            ),
          ),
          const FloatingImage(
            asset: 'assets/images/feature_core.png',
            size: 120,
            icon: Icons.hub_rounded,
            color: AppColors.violet,
            shape: PlaceholderShape.crystal,
            phase: 0.3,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(18),
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon3D(icon: icon, color: color, size: 44),
          const SizedBox(height: 18),
          Text(value, style: AppText.display(36)),
          const SizedBox(height: 4),
          Text(label, style: AppText.tag()),
        ],
      ),
    );
  }
}

class _WeekChart extends StatelessWidget {
  const _WeekChart();

  static const _values = [0.4, 0.65, 0.5, 0.92, 0.7, 0.35, 0.8];
  static const _days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('FLUJO SEMANAL', style: AppText.tag()),
          const SizedBox(height: 18),
          SizedBox(
            height: 130,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < _values.length; i++)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: _values[i]),
                        duration: Duration(milliseconds: 800 + i * 90),
                        curve: Curves.easeOutCubic,
                        builder: (context, v, _) {
                          final top = _values[i] > 0.9;
                          return Container(
                            width: 28,
                            height: 90 * v,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: top
                                    ? const [AppColors.accent, AppColors.violet]
                                    : [
                                        Colors.white.withValues(alpha: 0.22),
                                        Colors.white.withValues(alpha: 0.06),
                                      ],
                              ),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.12),
                              ),
                              boxShadow: top
                                  ? [
                                      BoxShadow(
                                        color: AppColors.accent
                                            .withValues(alpha: 0.3),
                                        blurRadius: 16,
                                      ),
                                    ]
                                  : null,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      Text(_days[i], style: AppText.tag(size: 11)),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── CONEXIONES ─────────────────────────

class _Node {
  const _Node(this.icon, this.color, this.name, this.desc, this.status);

  final IconData icon;
  final Color color;
  final String name;
  final String desc;
  final String status;
}

const _nodes = [
  _Node(Icons.cloud_sync_rounded, AppColors.accent, 'Nube personal',
      'Copia automática de tus notas', 'ACTIVO'),
  _Node(Icons.devices_rounded, AppColors.violet, 'Dispositivos',
      '3 equipos enlazados', 'ACTIVO'),
  _Node(Icons.hub_rounded, AppColors.ok, 'Red neural',
      'Sugerencias entre ideas', 'APRENDIENDO'),
  _Node(Icons.shield_rounded, AppColors.accent, 'Bóveda',
      'Cifrado de extremo a extremo', 'PROTEGIDO'),
];

class ConnectionsTab extends StatelessWidget {
  const ConnectionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return _TabScroll(
      children: [
        Reveal(child: Text('4 NODOS EN LA RED', style: AppText.tag())),
        const SizedBox(height: 12),
        Reveal(
          delayMs: 60,
          child: GlassCard(
            glow: AppColors.ok,
            padding: const EdgeInsets.fromLTRB(14, 14, 20, 14),
            child: Row(
              children: [
                const FloatingImage(
                  asset: 'assets/images/card_crystal.png',
                  size: 100,
                  icon: Icons.diamond_rounded,
                  color: AppColors.ok,
                  shape: PlaceholderShape.crystal,
                  phase: 0.5,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Nodo Cristal', style: AppText.title(20)),
                      const SizedBox(height: 6),
                      Text('Red principal sincronizada y cifrada.',
                          style: AppText.body()),
                      const SizedBox(height: 10),
                      const _Chip(text: 'SINCRONIZADO', color: AppColors.ok),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < _nodes.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Reveal(
              delayMs: 120 + i * 70,
              from: const Offset(0, 24),
              child: _NodeTile(node: _nodes[i]),
            ),
          ),
      ],
    );
  }
}

class _NodeTile extends StatelessWidget {
  const _NodeTile({required this.node});

  final _Node node;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      radius: 24,
      onTap: () {},
      child: Row(
        children: [
          Icon3D(icon: node.icon, color: node.color, size: 48),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(node.name, style: AppText.title(16)),
                const SizedBox(height: 3),
                Text(
                  node.desc,
                  style: AppText.body(12.5),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _Chip(text: node.status, color: AppColors.ok),
        ],
      ),
    );
  }
}

// ───────────────────────── ACTIVIDAD ─────────────────────────

class _Event {
  const _Event(this.time, this.title, this.sub, this.icon, this.color);

  final String time;
  final String title;
  final String sub;
  final IconData icon;
  final Color color;
}

const _events = [
  _Event('09:12', 'Sincronización completa', 'Todos los nodos al día',
      Icons.check_circle_rounded, AppColors.ok),
  _Event('10:40', 'Nueva idea guardada', 'Interfaz con profundidad',
      Icons.lightbulb_rounded, AppColors.accent),
  _Event('12:05', 'Dispositivo enlazado', 'Se añadió un equipo nuevo',
      Icons.link_rounded, AppColors.violet),
  _Event('15:30', 'Resumen generado', 'El informe semanal está listo',
      Icons.article_rounded, AppColors.accent),
];

class ActivityTab extends StatelessWidget {
  const ActivityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return _TabScroll(
      children: [
        Reveal(
          child: GlassCard(
            glow: AppColors.accent,
            padding: const EdgeInsets.fromLTRB(22, 18, 10, 18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('HOY', style: AppText.tag(color: AppColors.accent)),
                      const SizedBox(height: 8),
                      Text('Resumen del día', style: AppText.title(20)),
                      const SizedBox(height: 6),
                      Text('${_events.length} eventos registrados',
                          style: AppText.body()),
                    ],
                  ),
                ),
                const FloatingImage(
                  asset: 'assets/images/card_cube.png',
                  size: 104,
                  icon: Icons.view_in_ar_rounded,
                  color: AppColors.accent,
                  shape: PlaceholderShape.cube,
                  phase: 0.7,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        for (var i = 0; i < _events.length; i++)
          Reveal(
            delayMs: 100 + i * 80,
            from: const Offset(0, 22),
            child: _TimelineRow(event: _events[i]),
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event});

  final _Event event;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 46,
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(event.time, style: AppText.tag(size: 11)),
            ),
          ),
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: event.color,
                  boxShadow: [
                    BoxShadow(
                      color: event.color.withValues(alpha: 0.6),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(width: 1.5, color: AppColors.hairline),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: GlassCard(
                padding: const EdgeInsets.all(14),
                radius: 20,
                child: Row(
                  children: [
                    Icon3D(icon: event.icon, color: event.color, size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            event.title,
                            style: AppText.title(14.5),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            event.sub,
                            style: AppText.body(12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
