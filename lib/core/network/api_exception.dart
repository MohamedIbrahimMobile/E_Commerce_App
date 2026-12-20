import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  factory ApiException.fromDioException(DioException error) {
    final data = error.response?.data;

    // API error message
    if (data is Map && data['message'] != null) {
      final message = data['message'].toString();

      if (message.trim().isNotEmpty) {
        return ApiException(message);
      }
    }

    // Network errors
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException('Connection timed out. Please try again.');

      case DioExceptionType.connectionError:
        return const ApiException(
          'No internet connection. Please check your network.',
        );

      case DioExceptionType.badResponse:
        return _fromStatusCode(error.response?.statusCode);

      default:
        return const ApiException('Something went wrong. Please try again.');
    }
  }

  static ApiException _fromStatusCode(int? statusCode) {
    switch (statusCode) {
      case 401:
        return const ApiException(
          'Your session has expired. Please sign in again.',
        );
      case 403:
        return const ApiException(
          'You are not allowed to perform this action.',
        );
      case 404:
        return const ApiException('The requested information was not found.');
      case 422:
        return const ApiException('Please check the information you entered.');
      case 500:
      case 502:
      case 503:
      case 504:
        return const ApiException('Server error. Please try again later.');
      default:
        return const ApiException('Something went wrong. Please try again.');
    }
  }

  @override
  String toString() => message;
}
