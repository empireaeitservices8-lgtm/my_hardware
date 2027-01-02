import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Debug-only Dio interceptor that logs outgoing requests, responses, and errors.
class ApiDebugLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('┌── [API REQUEST] ${options.method} ${options.uri}');
      if (options.queryParameters.isNotEmpty) {
        debugPrint('│ Query: ${options.queryParameters}');
      }
      if (options.data != null) {
        debugPrint('│ Body: ${options.data}');
      }
      debugPrint('└────────────────────────────────────────────────');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      debugPrint(
        '┌── [API RESPONSE] ${response.statusCode} ${response.requestOptions.uri}',
      );
      debugPrint('│ Data: ${response.data}');
      debugPrint('└────────────────────────────────────────────────');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '┌── [API ERROR] ${err.response?.statusCode ?? err.type.name} ${err.requestOptions.uri}',
      );
      debugPrint('│ Message: ${err.message}');
      if (err.response?.data != null) {
        debugPrint('│ Data: ${err.response?.data}');
      }
      debugPrint('└────────────────────────────────────────────────');
    }
    handler.next(err);
  }
}
