import 'dart:async';

import 'package:tiresense/features/sensors/domain/models/sensor_frame.dart';
import 'package:tiresense/features/sensors/domain/repositories/sensor_repository.dart';

final class MockedSensorRepository implements SensorRepository {
  final StreamController<SensorFrame> _frames = StreamController<SensorFrame>.broadcast();

  void emit(SensorFrame frame) => _frames.add(frame);

  @override
  Stream<SensorFrame> watchFrames() => _frames.stream;

  @override
  Future<void> requestFrame() async {}

  @override
  Future<String> findSensor() async => 'SENSOR_005';

  @override
  void addSensor(String sensorId) {}

  @override
  void startStream() {}

  @override
  void stopStream() {}
}
