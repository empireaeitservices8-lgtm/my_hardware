import 'package:dio/dio.dart';

import '../models/app_error_model.dart';
import '../utils/exceptions.dart';

/// Mixin providing standardized HTTP response validation and Dio/exception parsing.
mixin WebAPIMixin {
  /// Validates HTTP status codes and response payload structure.
  /// Returns true when response is successful, otherwise invokes [onError].
  bool validateResStatusData(
    Response<dynamic> response, {
    void Function(AppError error)? onError,
  }) {
    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    if (statusCode >= 200 && statusCode < 300) {
      if (data is Map<String, dynamic>) {
        final success = data['success'];
        if (success is bool && !success) {
          final error = AppError.fromJson(data, statusCode: statusCode);
          onError?.call(error);
          return false;
        }
      }
      return true;
    }

    final error = _extractErrorFromData(data, statusCode: statusCode);
    onError?.call(error);
    return false;
  }

  /// Parses a [DioException] into a standardized [AppError].
  AppError onDioError(DioException exception) {
    final statusCode = exception.response?.statusCode;
    final responseData = exception.response?.data;

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return AppError(
          message: 'Connection timed out. Please check your internet and try again.',
          statusCode: statusCode,
          data: responseData,
        );

      case DioExceptionType.connectionError:
        return AppError(
          message: 'No internet connection. Please check your network settings.',
          statusCode: statusCode,
          data: responseData,
        );

      case DioExceptionType.cancel:
        return AppError(
          message: 'Request was cancelled.',
          statusCode: statusCode,
          data: responseData,
        );

      case DioExceptionType.badCertificate:
        return AppError(
          message: 'Unable to verify server security certificate.',
          statusCode: statusCode,
          data: responseData,
        );

      case DioExceptionType.badResponse:
        return _extractErrorFromData(responseData, statusCode: statusCode);

      case DioExceptionType.unknown:
        return AppError(
          message: exception.message ?? 'An unexpected network error occurred.',
          statusCode: statusCode,
          data: responseData,
        );
    }
  }

  /// Normalizes any thrown exception into a standardized [AppError].
  AppError handleAPIException(Object error) {
    if (error is DioException) {
      return onDioError(error);
    }
    if (error is AppException) {
      return AppError(
        message: error.message,
        statusCode: error.statusCode,
        data: error.data,
      );
    }
    return AppError(
      message: error.toString().replaceFirst('Exception: ', ''),
    );
  }

  AppError _extractErrorFromData(dynamic data, {int? statusCode}) {
    if (data is Map<String, dynamic>) {
      return AppError.fromJson(data, statusCode: statusCode);
    }
    if (data is String && data.trim().isNotEmpty) {
      return AppError(message: data.trim(), statusCode: statusCode, data: data);
    }
    return AppError(
      message: _defaultMessageForStatus(statusCode),
      statusCode: statusCode,
      data: data,
    );
  }

  String _defaultMessageForStatus(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Invalid request. Please check your input.';
      case 401:
        return 'Your session has expired. Please sign in again.';
      case 403:
        return 'You do not have permission to perform this action.';
      case 404:
        return 'Requested resource was not found.';
      case 409:
        return 'Conflict detected. Please try again.';
      case 422:
        return 'Validation failed. Please review your details.';
      case 500:
      case 502:
      case 503:
        return 'Server is currently unavailable. Please try again shortly.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
