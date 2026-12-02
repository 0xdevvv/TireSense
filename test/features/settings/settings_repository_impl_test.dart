import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiresense/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/settings.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fromName falls back to celsius for an unknown name', () {
    expect(TemperatureUnit.fromName('kelvin'), TemperatureUnit.celsius);
    expect(PressureUnit.fromName('kpa'), PressureUnit.bar);
  });

  test('load falls back when the stored name is unknown, and save replaces it', () async {
    SharedPreferences.setMockInitialValues({
      'settings.temperature_unit': 'kelvin',
      'settings.pressure_unit': 'kpa',
    });
    final preferences = await SharedPreferences.getInstance();
    final repository = SettingsRepositoryImpl(preferences);

    expect(repository.load().temperatureUnit, TemperatureUnit.celsius);
    expect(repository.load().pressureUnit, PressureUnit.bar);
    expect(repository.load().continuousStream, isFalse);

    await repository.save(const Settings(
      temperatureUnit: TemperatureUnit.fahrenheit,
      pressureUnit: PressureUnit.psi,
      continuousStream: true,
    ));

    expect(repository.load().temperatureUnit, TemperatureUnit.fahrenheit);
    expect(repository.load().pressureUnit, PressureUnit.psi);
    expect(repository.load().continuousStream, isTrue);
  });
}
