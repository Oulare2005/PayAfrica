import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;
  ApiClient(String baseUrl, {String? token})
      : _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
    headers: token != null ? {'Authorization': 'Bearer $token'} : null,
  ));

  Future<Response> syncSales(List<Map<String, dynamic>> sales) async {
    return _dio.post('/api/payment/sync', data: {'sales': sales});
  }
}
