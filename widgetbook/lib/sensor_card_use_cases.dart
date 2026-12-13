import 'package:flutter/material.dart';
import 'package:tiresense/core/result/failure.dart';
import 'package:tiresense/features/sensors/presentation/states/sensor_state.dart';
import 'package:tiresense/features/sensors/presentation/states/serial_number_state.dart';
import 'package:tiresense/features/sensors/presentation/widgets/sensor_card.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'catalog.dart';

@widgetbook.UseCase(
  name: 'Playground',
  type: SensorCard,
  path: '[Sensors]/Sensor card',
)
Widget sensorCardPlayground(BuildContext context) {
  final serial = context.knobs.object.dropdown(
    label: 'Serial number',
    options: CatalogSerial.values,
    initialOption: CatalogSerial.ready,
    labelBuilder: _serialLabel,
  );

  return catalogCards(
    temperatureUnit: context.knobs.object.segmented(
      label: 'Temperature unit',
      options: TemperatureUnit.values,
      labelBuilder: (unit) => switch (unit) {
        TemperatureUnit.celsius => '°C',
        TemperatureUnit.fahrenheit => '°F',
      },
    ),
    pressureUnit: context.knobs.object.segmented(
      label: 'Pressure unit',
      options: PressureUnit.values,
      labelBuilder: (unit) => switch (unit) {
        PressureUnit.bar => 'bar',
        PressureUnit.psi => 'psi',
      },
    ),
    sensors: [
      catalogSensor(
        id: 'SENSOR_001',
        pressure: context.knobs.double.slider(
          label: 'Pressure (bar)',
          initialValue: 2.4,
          min: 1.2,
          max: 3.6,
          divisions: 24,
        ),
        temperature: context.knobs.double.slider(
          label: 'Temperature (°C)',
          initialValue: 24,
          min: -10,
          max: 80,
          divisions: 90,
        ),
        rssi: context.knobs.int.slider(
          label: 'RSSI (dBm)',
          initialValue: -64,
          min: -110,
          max: -40,
        ),
        batteryLevel: context.knobs.int.slider(
          label: 'Battery',
          initialValue: 92,
          max: 100,
        ),
        stale: context.knobs.boolean(label: 'Stale'),
        serialNumber: catalogSerial(
          serial,
          context.knobs.string(
            label: 'Serial number text',
            initialValue: 'TS-4F91-00182',
          ),
        ),
      ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Fleet',
  type: SensorCard,
  path: '[Sensors]/Sensor card',
)
Widget sensorCardFleet(BuildContext context) {
  final count = context.knobs.int.slider(
    label: 'Sensors',
    initialValue: 4,
    min: 1,
    max: 10,
  );

  final presets = <SensorState Function(String id)>[
    (id) => catalogSensor(id: id),
    (id) => catalogSensor(id: id, batteryLevel: 18, pressure: 2.05),
    (id) => catalogSensor(id: id, stale: true, rssi: -96),
    (id) => catalogSensor(id: id, batteryLevel: 0, serialNumber: SerialNumberFailed(NetworkFailure())),
  ];
  

  return catalogCards(
    sensors: [
    for (var i = 1; i <= count; i++)
      presets[(i - 1) % presets.length]('SENSOR_${i.toString().padLeft(3, '0')}'),
    ],
  );
}

String _serialLabel(CatalogSerial serial) {
  return switch (serial) {
    CatalogSerial.ready => 'Ready',
    CatalogSerial.loading => 'Loading',
    CatalogSerial.network => 'Network error',
    CatalogSerial.notFound => 'Not found',
    CatalogSerial.unknown => 'Unexpected error',
  };
}
