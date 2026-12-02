import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/background.dart';
import '../widgets/floating_image.dart';
import '../widgets/glass_card.dart';
import '../widgets/glow_button.dart';
import '../widgets/reveal.dart';
import '../widgets/routes.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _enter() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(fadeScaleRoute(const HomeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
              return SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: c.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Reveal(
                          child: Row(
                            children: [
                              Text('NEXO / ACCESO', style: AppText.tag()),
                              const Spacer(),
                              const _StatusPill(),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Transform.translate(
                              offset: const Offset(22, 0),
                              child: Hero(
                                tag: 'nexo-orb',
                                child: FloatingImage(
                                  asset: 'assets/images/hero_orb.png',
                                  size: 190,
                                  icon: Icons.blur_on_rounded,
                                  color: AppColors.violet,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Reveal(
                            delayMs: 120,
                            child: Text.rich(
                              TextSpan(children: [
                                const TextSpan(text: 'Tu espacio\nneural'),
                                TextSpan(
                                  text: '.',
                                  style: TextStyle(color: AppColors.accent),
                                ),
                              ]),
                              style: AppText.display(50),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Reveal(
                            delayMs: 200,
                            child: Text(
                              'Conecta ideas, nodos y rutinas en un solo panel. '
                              'Entra con cualquier credencial.',
                              style: AppText.body(14),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 22),
                        child: Reveal(
                          delayMs: 280,
                          child: Column(
                            children: [
                              GlassCard(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  children: [
                                    _Field(
                                      label: 'CORREO',
                                      hint: 'tu@correo.com',
                                      controller: _email,
                                      icon: Icons.alternate_email_rounded,
                                      keyboard: TextInputType.emailAddress,
                                      action: TextInputAction.next,
                                    ),
                                    const SizedBox(height: 16),
                                    _Field(
                                      label: 'CONTRASEÑA',
                                      hint: '••••••••',
                                      controller: _pass,
                                      icon: Icons.lock_outline_rounded,
                                      obscure: _obscure,
                                      action: TextInputAction.done,
                                      onSubmit: (_) => _enter(),
                                      suffix: IconButton(
                                        onPressed: () =>
                                            setState(() => _obscure = !_obscure),
                                        icon: Icon(
                                          _obscure
                                              ? Icons.visibility_off_rounded
                                              : Icons.visibility_rounded,
                                          size: 20,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              GlowButton(
                                label: 'ENTRAR',
                                loading: _loading,
                                onTap: _enter,
                              ),
                              const SizedBox(height: 4),
                              TextButton(
                                onPressed: _loading ? null : _enter,
                                child: Text(
                                  'ACCESO RÁPIDO',
                                  style: AppText.tag(color: AppColors.text),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 16),
                        child: Center(
                          child: Text('V1.0  ·  FUNCIONA SIN CONEXIÓN',
                              style: AppText.tag(size: 9.5)),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.ok.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.ok.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.ok,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          Text('LOCAL SEGURO', style: AppText.tag(color: AppColors.text, size: 9.5)),
        ],
      ),
    );
  }
}

OutlineInputBorder _border(Color c, [double w = 1.2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: c, width: w),
    );

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.keyboard,
    this.action,
    this.onSubmit,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboard;
  final TextInputAction? action;
  final ValueChanged<String>? onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.tag()),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboard,
          textInputAction: action,
          onSubmitted: onSubmit,
          cursorColor: AppColors.accent,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.muted.withValues(alpha: 0.6)),
            prefixIcon: Icon(icon, size: 20, color: AppColors.muted),
            suffixIcon: suffix,
            filled: true,
            fillColor: AppColors.bg.withValues(alpha: 0.6),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            border: _border(AppColors.hairline),
            enabledBorder: _border(AppColors.hairline),
            focusedBorder: _border(AppColors.accent, 1.6),
          ),
        ),
      ],
    );
  }
}
