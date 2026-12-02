import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF17191D);
  static const surface = Color(0xFF242830);
  static const text = Color(0xFFF2F0E8);
  static const accent = Color(0xFFC8F169);
  static const violet = Color(0xFF7657A6);
  static const ok = Color(0xFF548889);

  static Color get muted => text.withValues(alpha: 0.55);
  static Color get hairline => Colors.white.withValues(alpha: 0.09);
}

class AppText {
  /// Titulares editoriales: peso alto, tracking cerrado.
  static TextStyle display(double size, {Color color = AppColors.text}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w800,
        letterSpacing: -size * 0.045,
        height: 0.98,
        color: color,
      );

  /// Etiquetas técnicas en monospace.
  static TextStyle tag({Color? color, double size = 10.5}) => TextStyle(
        fontFamily: 'monospace',
        fontSize: size,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.6,
        color: color ?? AppColors.muted,
      );

  static TextStyle title([double size = 17]) => TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: AppColors.text,
      );

  static TextStyle body([double size = 13]) =>
      TextStyle(fontSize: size, height: 1.4, color: AppColors.muted);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.dark(
    primary: AppColors.accent,
    onPrimary: AppColors.bg,
    secondary: AppColors.violet,
    onSecondary: AppColors.text,
    tertiary: AppColors.ok,
    surface: AppColors.surface,
    onSurface: AppColors.text,
  );
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bg,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    textTheme: ThemeData.dark()
        .textTheme
        .apply(bodyColor: AppColors.text, displayColor: AppColors.text),
  );
}
