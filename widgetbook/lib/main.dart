import 'package:flutter/material.dart';
import 'package:tiresense/l10n/app_localizations.dart';
import 'package:tiresense/shared/theme/app_theme.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'main.directories.g.dart';

void main() {
  runApp(const WidgetbookApp());
}

final _lightTheme = WidgetbookTheme(name: 'Light', data: AppTheme.light());
final _darkTheme = WidgetbookTheme(name: 'Dark', data: AppTheme.dark());

@widgetbook.App()
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: directories,
      addons: [
        ViewportAddon(Viewports.all),
        MaterialThemeAddon(
          themes: [_lightTheme, _darkTheme],
          initialTheme: _lightTheme,
        ),
        LocalizationAddon(
          locales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          initialLocale: const Locale('en'),
        ),
        TextScaleAddon(initialScale: 1),
        AlignmentAddon(initialAlignment: Alignment.topCenter),
      ],
    );
  }
}
