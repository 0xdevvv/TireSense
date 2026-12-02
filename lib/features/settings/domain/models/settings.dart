import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';

final class Settings {
  final TemperatureUnit temperatureUnit;
  final PressureUnit pressureUnit;
  final bool continuousStream;

  const Settings({
    this.temperatureUnit = TemperatureUnit.celsius,
    this.pressureUnit = PressureUnit.bar,
    this.continuousStream = false,
  });

  Settings copyWith({
    TemperatureUnit? temperatureUnit,
    PressureUnit? pressureUnit,
    bool? continuousStream,
  }) {
    return Settings(
      temperatureUnit: temperatureUnit ?? this.temperatureUnit,
      pressureUnit: pressureUnit ?? this.pressureUnit,
      continuousStream: continuousStream ?? this.continuousStream,
    );
  }
}
