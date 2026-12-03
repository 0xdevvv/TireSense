import 'package:flutter_test/flutter_test.dart';
import 'package:tiresense/core/result/failure.dart';
import 'package:tiresense/core/result/result.dart';
import 'package:tiresense/features/sensors/data/dto/serial_number_dto.dart';
import 'package:tiresense/features/sensors/data/repositories/serial_number_repository_impl.dart';
import '../../mocks/mock_sensor_api.dart';

void main() {
  group('SerialNumberRepositoryImpl', () {
    test('returns the serial number', () async {
      final repository = SerialNumberRepositoryImpl(
        MockSensorApi(
          SerialNumberDto(sensorId: 'SENSOR_001', serialNumber: 'SN-2026-0001'),
        ),
      );

      final result = await repository.getSerialNumber('SENSOR_001');

      expect(result, Success<String>('SN-2026-0001'));
    });

    test('maps HTTP 404 to NotFoundFailure', () async {
      final repository = SerialNumberRepositoryImpl(
        MockSensorApi.httpStatus(404),
      );

      final result = await repository.getSerialNumber('SENSOR_999');

      expect(result, ErrorResult<String>(NotFoundFailure()));
    });

    test('maps HTTP 503 to NetworkFailure', () async {
      final repository = SerialNumberRepositoryImpl(
        MockSensorApi.httpStatus(503),
      );

      final result = await repository.getSerialNumber('SENSOR_001');

      expect(result, ErrorResult<String>(NetworkFailure()));
    });

    test('maps a bad payload to UnknownFailure', () async {
      final repository = SerialNumberRepositoryImpl(
        MockSensorApi.error(
          const FormatException('Invalid payload.'),
        ),
      );

      final result = await repository.getSerialNumber('SENSOR_001');

      expect(result, ErrorResult<String>(UnknownFailure()));
    });
  });
}
