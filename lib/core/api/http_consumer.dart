import 'dart:convert';
import 'package:http_interceptor/http_interceptor.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/app_interceptor.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/services/services_locator.dart';

class HttpConsumer implements ApiConsumer {
  http.Client _client;

  HttpConsumer(this._client) {
    _client = InterceptedClient.build(
      interceptors: [getIt<AppInterceptor>()],
    );
  }

  @override
  Future<http.Response> get(String path, Map<String, String>? parameter,
      Map<String, String>? headers) async {
    final response = await _client.get(Uri.parse(EndPoints.baseUrl + path),
        headers: headers);
    return response;
  }

  @override
  Future<http.Response> post(String path, Map<String, dynamic>? body,
      Map<String, String>? headers) async {
    final response = await _client.post(Uri.parse(EndPoints.baseUrl + path),
        body: json.encode(body), headers: headers);
    return response;
  }
}
