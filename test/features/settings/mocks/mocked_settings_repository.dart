import 'package:tiresense/features/settings/domain/models/settings.dart';
import 'package:tiresense/features/settings/domain/repositories/settings_repository.dart';

final class MockedSettingsRepository implements SettingsRepository {
  @override
  Settings load() => const Settings();

  @override
  Future<void> save(Settings settings) async {}
}
