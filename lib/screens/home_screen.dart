import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/background.dart';
import '../widgets/floating_image.dart';
import '../widgets/icon_3d.dart';
import '../widgets/neo_tab_bar.dart';
import '../widgets/press_scale.dart';
import '../widgets/reveal.dart';
import '../widgets/routes.dart';
import 'home_tabs.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int i) {
    _pages.animateToPage(
      i,
      duration: const Duration(milliseconds: 480),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    Hero(
                      tag: 'nexo-orb',
                      child: FloatingImage(
                        asset: 'assets/images/hero_orb.png',
                        size: 54,
                        amplitude: 2.5,
                        seconds: 3,
                        icon: Icons.blur_on_rounded,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('SESIÓN ACTIVA',
                              style: AppText.tag(color: AppColors.accent)),
                          const SizedBox(height: 4),
                          Text('Hola de nuevo', style: AppText.title(18)),
                        ],
                      ),
                    ),
                    PressScale(
                      onTap: () => Navigator.of(context)
                          .pushReplacement(fadeScaleRoute(const LoginScreen())),
                      child: const Icon3D(
                        icon: Icons.logout_rounded,
                        color: AppColors.violet,
                        size: 44,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Reveal(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text.rich(
                      TextSpan(children: [
                        const TextSpan(text: 'Panel\nneural'),
                        TextSpan(
                          text: '.',
                          style: TextStyle(color: AppColors.accent),
                        ),
                      ]),
                      style: AppText.display(48),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: NeoTabBar(
                  controller: _pages,
                  current: _index,
                  labels: const ['Resumen', 'Conexiones', 'Actividad'],
                  icons: const [
                    Icons.grid_view_rounded,
                    Icons.hub_rounded,
                    Icons.timeline_rounded,
                  ],
                  onTap: _go,
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pages,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (i) => setState(() => _index = i),
                  children: const [
                    SummaryTab(),
                    ConnectionsTab(),
                    ActivityTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
