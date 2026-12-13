import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tiresense/core/result/failure.dart';
import 'package:tiresense/features/sensors/domain/models/sensor_reading.dart';
import 'package:tiresense/features/sensors/presentation/states/sensor_page_state.dart';
import 'package:tiresense/features/sensors/presentation/states/sensor_state.dart';
import 'package:tiresense/features/sensors/presentation/states/sensors_state.dart';
import 'package:tiresense/features/sensors/presentation/states/serial_number_state.dart';
import 'package:tiresense/features/sensors/presentation/view_models/sensors_view_model.dart';
import 'package:tiresense/features/sensors/presentation/widgets/sensor_card.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';

final _catalogPageProvider = Provider<SensorPageState>(
  (ref) => throw StateError('Catalog page state is only available inside a use case'),
);

enum CatalogSerial {
  ready,
  loading,
  network,
  notFound,
  unknown,
}

SensorState catalogSensor({
  required String id,
  double pressure = 2.4,
  double temperature = 24,
  int rssi = -64,
  int batteryLevel = 92,
  SerialNumberState serialNumber = const SerialNumberReady('TS-4F91-00182'),
  bool stale = false,
}) {
  return SensorState(
    reading: SensorReading(
      id: id,
      pressure: pressure,
      temperature: temperature,
      rssi: rssi,
      batteryLevel: batteryLevel,
    ),
    serialNumber: serialNumber,
    isStale: stale,
  );
}

SerialNumberState catalogSerial(CatalogSerial serial, String serialNumber) {
  return switch (serial) {
    CatalogSerial.ready => SerialNumberReady(serialNumber),
    CatalogSerial.loading => const SerialNumberLoading(),
    CatalogSerial.network => SerialNumberFailed(NetworkFailure()),
    CatalogSerial.notFound => SerialNumberFailed(NotFoundFailure()),
    CatalogSerial.unknown => SerialNumberFailed(UnknownFailure()),
  };
}

Widget catalogCards({
  required List<SensorState> sensors,
  TemperatureUnit temperatureUnit = TemperatureUnit.celsius,
  PressureUnit pressureUnit = PressureUnit.bar,
}) {
  final page = SensorPageState(
    sensors: SensorsState.preview(sensors),
    temperatureUnit: temperatureUnit,
    pressureUnit: pressureUnit,
  );

  return ProviderScope(
    overrides: [
      _catalogPageProvider.overrideWithValue(page),
      sensorsViewModelProvider.overrideWithBuild((ref, notifier) {
        return ref.watch(_catalogPageProvider);
      }),
    ],
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final sensor in sensors) ...[
              SensorCard(sensorId: sensor.reading.id),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    ),
  );
}
