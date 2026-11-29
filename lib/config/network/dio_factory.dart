import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../api/api_constants.dart';
import '../cache/token_storage.dart';
import 'auth_interceptor.dart';

abstract class DioFactory {
  static BaseOptions get _options => BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 20),
    headers: {'Accept': 'application/json'},
  );

  /// No auth interceptor. Used for the refresh-token request only.
  static Dio plain() {
    final dio = Dio(_options);
    if (kDebugMode) dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }

  /// Used for all normal requests.
  static Dio authorized(TokenStorage tokens, Dio refreshDio) {
    final dio = Dio(_options);
    dio.interceptors.add(AuthInterceptor(tokens, dio, refreshDio));
    if (kDebugMode) dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }
}
