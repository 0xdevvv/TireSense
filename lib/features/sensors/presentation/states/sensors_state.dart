import 'package:tiresense/features/sensors/domain/models/sensor_frame.dart';
import 'package:tiresense/features/sensors/presentation/states/sensor_state.dart';
import 'package:tiresense/features/sensors/presentation/states/serial_number_state.dart';

final class SensorsState {
  final Map<String, SensorState> _sensors;
  final List<String> _sensorIds;

  const SensorsState({
    this._sensors = const {}, 
    this._sensorIds = const [], 
  });

  factory SensorsState.preview(Iterable<SensorState> sensors) {
    final byId = {for (final sensor in sensors) sensor.reading.id: sensor};
    final ids = byId.keys.toList()..sort();
    return SensorsState(sensors: byId, sensorIds: ids);
  }

  List<String> get sensorIds => _sensorIds;
  SensorState? sensor(String sensorId) => _sensors[sensorId];

  ({SensorsState state, List<String> pendingSerialNumbers}) applyFrame(SensorFrame frame) {
    final arrived = {for (final reading in frame.readings) reading.id: reading};
    final sensors = {..._sensors};
    final pendingSerialNumbers = <String>[];

    for (final id in {...sensors.keys, ...arrived.keys}) {
      final currentSensor = sensors[id];
      final isNewSensor = currentSensor == null;
      final newReading = arrived[id];

      sensors[id] = SensorState(
        reading: newReading ?? currentSensor!.reading,
        serialNumber: isNewSensor ? const SerialNumberLoading() : currentSensor.serialNumber,
        isStale: newReading == null,
      );
      
      if (isNewSensor) {
        pendingSerialNumbers.add(id);
      }
    }

    return (
      state: SensorsState(
        sensors: sensors,
        sensorIds: _getSensorIds(sensors),
      ),
      pendingSerialNumbers: pendingSerialNumbers,
    );
  }

  List<String> _getSensorIds(Map<String, SensorState> sensors) {
    if (sensors.length == _sensorIds.length && _sensorIds.every(sensors.containsKey)) {
      return _sensorIds;
    }
    
    return sensors.keys.toList()..sort();
  }

  SensorsState updateSerialNumber(
    String sensorId,
    SerialNumberState serialNumber,
  ) {
    final current = _sensors[sensorId];
    
    if (current == null) {
      return this;
    }

    final sensors = {..._sensors};
    sensors[sensorId] = current.copyWith(serialNumber: serialNumber);
    
    return SensorsState(
      sensors: sensors,
      sensorIds: _sensorIds,
    );
  }
}
