import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../helpers/sp_helper.dart';
import '../helpers/url_helpers.dart';
import '../models/app_error_model.dart';
import '../utils/interceptors.dart';
import '_mixins_api.dart';

/// Singleton HTTP client wrapping [Dio] with global request tracking,
/// debug logging, token header hydration, and generic response execution.
class WebAPIService with WebAPIMixin {
  WebAPIService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: UrlHelpers.baseURL,
        connectTimeout: const Duration(seconds: AppConfig.apiTimeoutSeconds),
        receiveTimeout: const Duration(seconds: AppConfig.apiTimeoutSeconds),
        sendTimeout: const Duration(seconds: AppConfig.apiTimeoutSeconds),
        headers: const <String, dynamic>{
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _setupInterceptors();
  }

  static final WebAPIService _instance = WebAPIService._internal();

  factory WebAPIService() => _instance;

  static WebAPIService get instance => _instance;

  late final Dio _dio;

  Dio get dio => _dio;

  /// Tracks the number of in-flight API requests that show the global loader.
  /// Pass `Options(extra: {'silentLoader': true})` on any request to opt out.
  static final ValueNotifier<int> activeRequestCount = ValueNotifier<int>(0);

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final isSilent = options.extra['silentLoader'] == true;
          if (!isSilent) {
            activeRequestCount.value = activeRequestCount.value + 1;
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          final isSilent = response.requestOptions.extra['silentLoader'] == true;
          if (!isSilent && activeRequestCount.value > 0) {
            activeRequestCount.value = activeRequestCount.value - 1;
          }
          handler.next(response);
        },
        onError: (error, handler) {
          final isSilent = error.requestOptions.extra['silentLoader'] == true;
          if (!isSilent && activeRequestCount.value > 0) {
            activeRequestCount.value = activeRequestCount.value - 1;
          }
          handler.next(error);
        },
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(ApiDebugLogInterceptor());
    }
  }

  /// Loads the persisted Bearer token from SharedPreferences into Dio headers.
  Future<void> initTokenToHeader() async {
    final token = await SPHelper.getToken();
    if (token != null && token.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  /// Updates or clears the Bearer token header directly.
  void setAuthToken(String? token) {
    if (token != null && token.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  /// Executes a [Dio] request with consistent validation, model conversion,
  /// and standardized [AppError] callbacks.
  Future<T?> executeAPI<T>({
    required Future<Response<dynamic>> methodToCall,
    required T Function(dynamic data) converter,
    void Function(AppError error)? onError,
    void Function(T result)? onSuccess,
  }) async {
    try {
      final response = await methodToCall;
      final isValid = validateResStatusData(response, onError: onError);
      if (!isValid) return null;

      final result = converter(response.data);
      onSuccess?.call(result);
      return result;
    } catch (error) {
      final appError = handleAPIException(error);
      onError?.call(appError);
      return null;
    }
  }
}
