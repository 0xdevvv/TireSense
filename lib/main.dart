import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiresense/app/settings_providers.dart';
import 'package:tiresense/features/sensors/presentation/views/sensors_page.dart';
import 'package:tiresense/features/settings/presentation/views/settings_page.dart';
import 'package:tiresense/l10n/app_localizations.dart';
import 'package:tiresense/shared/theme/app_theme.dart';

Future<void> main() async {
  _setUpErrorHandling();
  
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  
  runApp(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences)
    ],
    child: const TireSenseApp()
  ));
}

class TireSenseApp extends StatelessWidget {
  const TireSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TireSense',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: '/',
      routes: {
        '/': (_) => const SensorsPage(),
        '/settings': (_) => const SettingsPage(),
      },
    );
  }
}

void _setUpErrorHandling() {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };
  
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Unhandled error: $error\n$stack');
    return true;
  };
}