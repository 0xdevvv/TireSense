import 'package:tiresense/core/result/result.dart';
import 'package:tiresense/features/sensors/domain/repositories/serial_number_repository.dart';

final class MockedSerialNumberRepository implements SerialNumberRepository {
  Result<String> result;
  final List<String> requested = [];

  MockedSerialNumberRepository(this.result);

  @override
  Future<Result<String>> getSerialNumber(String sensorId) async {
    requested.add(sensorId);
    return result;
  }
}
