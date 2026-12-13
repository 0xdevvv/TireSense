import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tiresense/app/settings_providers.dart';
import 'package:tiresense/features/settings/domain/models/settings.dart';
import 'package:tiresense/features/settings/domain/repositories/settings_repository.dart';
import 'package:tiresense/features/settings/presentation/views/settings_page.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SettingsPage,
  path: '[Settings]/Settings',
)
Widget settingsPage(BuildContext context) {
  return ProviderScope(
    overrides: [
      settingsRepositoryProvider.overrideWith(
        (ref) => _MemorySettingsRepository(),
      ),
    ],
    child: const SettingsPage(),
  );
}

final class _MemorySettingsRepository implements SettingsRepository {
  Settings _settings = const Settings();

  @override
  Settings load() => _settings;

  @override
  Future<void> save(Settings settings) async {
    _settings = settings;
  }
}
