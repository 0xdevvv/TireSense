import 'package:tiresense/core/network/http_client.dart';

final class MockClient implements HttpClient {
  final Map<String, dynamic> body;
  String? lastPath;

  MockClient(this.body);

  @override
  Future<Map<String, dynamic>> get(String path) async {
    lastPath = path;
    return body;
  }
}
