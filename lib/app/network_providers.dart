import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tiresense/core/network/http_client.dart';
import 'package:tiresense/features/sensors/data/datasources/sensor/mock/mock_http_client.dart';

// DataSources

final httpClientProvider = Provider<HttpClient>((_) => MockHttpClient());
