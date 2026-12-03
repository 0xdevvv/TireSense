import 'package:tiresense/core/network/http_status_exception.dart';
import 'package:tiresense/features/sensors/data/datasources/sensor/api/sensor_api.dart';
import 'package:tiresense/features/sensors/data/dto/serial_number_dto.dart';

final class MockSensorApi implements SensorApi {
  final SerialNumberDto? dto;
  final Object? error;
  final int? statusCode;

  MockSensorApi(this.dto) : error = null, statusCode = null;

  MockSensorApi.httpStatus(this.statusCode) : dto = null, error = null;

  MockSensorApi.error(this.error) : dto = null, statusCode = null;

  @override
  Future<SerialNumberDto> getSerialNumber(String sensorId) async {
    if (statusCode != null) {
      throw HttpStatusException(statusCode!, '/api/sensors/$sensorId/serial-number');
    }
    if (error != null) {
      throw error!;
    }
    return dto!;
  }
}
