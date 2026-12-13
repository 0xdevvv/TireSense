import 'package:flutter/material.dart';
import 'package:tiresense/shared/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => forBrightness(Brightness.light);

  static ThemeData dark() => forBrightness(Brightness.dark);

  static ThemeData forBrightness(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.standard.primary,
      brightness: brightness,
    ).copyWith(primary: AppColors.standard.primary);

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      extensions: const [AppColors.standard],
    );
  }
}
