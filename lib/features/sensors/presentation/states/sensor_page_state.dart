import 'package:tiresense/features/sensors/presentation/states/sensors_state.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';

enum SensorButtonAction { simulate, start, stop }

class SensorPageState {
  final SensorsState sensors;
  final bool isStreaming;
  final SensorButtonAction action;
  final TemperatureUnit temperatureUnit;
  final PressureUnit pressureUnit;
  final bool hasStreamError;

  const SensorPageState({
    required this.sensors,
    this.isStreaming = false,
    this.action = SensorButtonAction.simulate,
    this.temperatureUnit = TemperatureUnit.celsius,
    this.pressureUnit = PressureUnit.bar,
    this.hasStreamError = false,
  });

  SensorPageState copyWith({
    SensorsState? sensors,
    bool? isStreaming,
    SensorButtonAction? action,
    TemperatureUnit? temperatureUnit,
    PressureUnit? pressureUnit,
    bool? hasStreamError,
  }) {
    return SensorPageState(
      sensors: sensors ?? this.sensors,
      isStreaming: isStreaming ?? this.isStreaming,
      action: action ?? this.action,
      temperatureUnit: temperatureUnit ?? this.temperatureUnit,
      pressureUnit: pressureUnit ?? this.pressureUnit,
      hasStreamError: hasStreamError ?? this.hasStreamError,
    );
  }
}