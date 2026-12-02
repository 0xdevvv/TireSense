import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiresense/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:tiresense/features/settings/domain/repositories/settings_repository.dart';
import 'package:tiresense/features/settings/domain/usecases/load_settings_use_case.dart';
import 'package:tiresense/features/settings/domain/usecases/save_settings_use_case.dart';

// DataSources

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (_) => throw UnimplementedError('SharedPreferences is created in main'),
);

// Repositories

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepositoryImpl(ref.watch(sharedPreferencesProvider))
);

// Use Cases

final saveSettingsUseCaseProvider = Provider(
  (ref) => SaveSettingsUseCase(ref.watch(settingsRepositoryProvider))
);

final loadSettingsUseCaseProvider = Provider(
  (ref) => LoadSettingsUseCase(ref.watch(settingsRepositoryProvider))
);
