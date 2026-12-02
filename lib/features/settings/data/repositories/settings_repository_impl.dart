import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/settings.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';
import 'package:tiresense/features/settings/domain/repositories/settings_repository.dart';

final class SettingsRepositoryImpl implements SettingsRepository {
  static const _unitKey = 'settings.temperature_unit';
  static const _pressureUnitKey = 'settings.pressure_unit';
  static const _continuousStreamKey = 'settings.continuous_stream';

  final SharedPreferences _preferences;

  const SettingsRepositoryImpl(this._preferences);

  @override
  Settings load() {
    final unitName = _preferences.getString(_unitKey) ?? TemperatureUnit.celsius.name;
    final pressureName = _preferences.getString(_pressureUnitKey) ?? PressureUnit.bar.name;

    return Settings(
      temperatureUnit: TemperatureUnit.fromName(unitName),
      pressureUnit: PressureUnit.fromName(pressureName),
      continuousStream: _preferences.getBool(_continuousStreamKey) ?? false,
    );
  }

  @override
  Future<void> save(Settings settings) async {
    await _preferences.setString(_unitKey, settings.temperatureUnit.name);
    await _preferences.setString(_pressureUnitKey, settings.pressureUnit.name);
    await _preferences.setBool(_continuousStreamKey, settings.continuousStream);
  }
}
