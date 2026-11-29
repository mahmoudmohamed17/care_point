import 'package:dio/dio.dart';

import '../cache/token_storage.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._tokens, this._dio, this._refreshDio);

  final TokenStorage _tokens;
  final Dio _dio;         // authorized Dio, used to retry the failed request
  final Dio _refreshDio;  // plain Dio, used only for the refresh call

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokens.accessToken;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final isUnauthorized = err.response?.statusCode == 401;
    final alreadyRetried = err.requestOptions.extra['retried'] == true;
    if (!isUnauthorized || alreadyRetried) return handler.next(err);

    try {
      final current = await _tokens.accessToken;
      final usedHeader = err.requestOptions.headers['Authorization'];

      // If an earlier queued request already refreshed, skip straight to retry.
      if (usedHeader == 'Bearer $current' && !await _refresh()) {
        await _tokens.clear();
        return handler.next(err);
      }

      final opts = err.requestOptions
        ..extra['retried'] = true
        ..headers['Authorization'] = 'Bearer ${await _tokens.accessToken}';
      handler.resolve(await _dio.fetch(opts));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refresh() async {
    final refresh = await _tokens.refreshToken;
    if (refresh == null) return false;
    try {
      final res = await _refreshDio
          .post('REFRESH_TOKEN_ENDPOINT', data: {'refresh_token': refresh});
      final data = res.data['data'];
      await _tokens.save(access: data['access_token'], refresh: data['refresh_token']);
      return true;
    } catch (_) {
      return false;
    }
  }
}