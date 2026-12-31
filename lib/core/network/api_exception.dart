import 'package:dio/dio.dart';

/// Represents a normalized API error returned by [DioClient].
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException({
    required this.message,
    this.statusCode,
  });

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: 'Connection timed out. Please check your internet connection.',
        );
      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: 'Request timed out while sending data.',
        );
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Server took too long to respond.',
        );
      case DioExceptionType.transformTimeout:
        return const ApiException(
          message: 'Request or response transformation timed out.',
        );
      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'Invalid SSL certificate.',
        );
      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Request was cancelled.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'Unable to connect to the server.',
        );
      case DioExceptionType.badResponse:
        return _fromStatusCode(
          error.response?.statusCode,
          error.response?.data,
        );
      case DioExceptionType.unknown:
        return const ApiException(
          message: 'An unexpected network error occurred.',
        );
    }
  }

  static ApiException _fromStatusCode(int? statusCode, dynamic data) {
    String? serverMessage;
    if (data is Map<String, dynamic> && data['message'] is String) {
      serverMessage = data['message'] as String;
    }

    switch (statusCode) {
      case 400:
        return ApiException(
          message: serverMessage ?? 'Bad request.',
          statusCode: statusCode,
        );
      case 401:
        return ApiException(
          message: serverMessage ?? 'Unauthorized. Please sign in again.',
          statusCode: statusCode,
        );
      case 403:
        return ApiException(
          message: serverMessage ?? 'Access forbidden.',
          statusCode: statusCode,
        );
      case 404:
        return ApiException(
          message: serverMessage ?? 'Requested resource not found.',
          statusCode: statusCode,
        );
      case 500:
      case 502:
      case 503:
        return ApiException(
          message: serverMessage ?? 'Server error. Please try again later.',
          statusCode: statusCode,
        );
      default:
        return ApiException(
          message: serverMessage ?? 'Request failed with status $statusCode.',
          statusCode: statusCode,
        );
    }
  }

  @override
  String toString() => 'ApiException(statusCode: $statusCode, message: $message)';
}
