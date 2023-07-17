import 'package:http/http.dart' as http;

abstract class ApiConsumer {
  Future<http.Response> get(String path, Map<String, String>? parameter,
      Map<String, String>? headers);

  Future<http.Response> post(
      String path, Map<String, dynamic>? body, Map<String, String>? headers);
}
