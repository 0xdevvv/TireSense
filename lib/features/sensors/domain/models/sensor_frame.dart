import 'package:tiresense/features/sensors/domain/models/sensor_reading.dart';

final class SensorFrame {
  final List<SensorReading> readings;

  SensorFrame({required List<SensorReading> readings})
    : readings = List.unmodifiable(readings);
}
