import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/api_endpoints.dart';

import '../cache/shared_prefs_utils.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

class ApiService {
  late final Dio _dio;

  ApiService(SharedPrefsUtils sharedPrefs) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(AuthInterceptor(sharedPrefs));
  }

  Future<Response> _request(Future<Response> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'Something went wrong. Please try again.';

      if (responseData is Map) {
        message = responseData['message']?.toString() ?? message;
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiException(message);
    }
  }

  // GET
  Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) {
    return _request(() => _dio.get(endpoint, queryParameters: queryParameters));
  }

  // POST
  Future<Response> post({
    required String endpoint,
    required Map<String, dynamic> data,
  }) {
    return _request(() => _dio.post(endpoint, data: data));
  }

  // PUT
  Future<Response> put({
    required String endpoint,
    required Map<String, dynamic> data,
  }) {
    return _request(() => _dio.put(endpoint, data: data));
  }

  // DELETE
  Future<Response> delete({
    required String endpoint,
    Map<String, dynamic>? data,
  }) {
    return _request(() => _dio.delete(endpoint, data: data));
  }
}
