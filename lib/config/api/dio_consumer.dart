import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../error_handler/app_exception.dart';
import '../error_handler/failure.dart';
import '../error_handler/failure_mapper.dart';
import '../network/connectivity_cubit.dart';
import '../network/connectivity_state.dart';
import 'api_constants.dart';
import 'api_consumer.dart';

@LazySingleton(as: ApiConsumer)
class DioConsumer implements ApiConsumer {
  DioConsumer(@Named(ApiConstants.authDio) this._dio, this._connectivity);

  final Dio _dio;
  final ConnectivityCubit _connectivity;

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query}) =>
      _send(() => _dio.get(path, queryParameters: query));

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    bool isFormData = false,
  }) => _send(
    () => _dio.post(
      path,
      data: _encode(body, isFormData),
      queryParameters: query,
    ),
  );

  @override
  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    bool isFormData = false,
  }) => _send(
    () => _dio.put(path, data: _encode(body, isFormData), queryParameters: query),
  );

  @override
  Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    bool isFormData = false,
  }) => _send(
    () => _dio.patch(
      path,
      data: _encode(body, isFormData),
      queryParameters: query,
    ),
  );

  @override
  Future<dynamic> delete(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) => _send(() => _dio.delete(path, data: body, queryParameters: query));

  Object? _encode(Map<String, dynamic>? body, bool isFormData) =>
      isFormData && body != null ? FormData.fromMap(body) : body;

  /// Single place where Dio errors are converted, so Dio never leaks out of this layer.
  Future<dynamic> _send(Future<Response<dynamic>> Function() request) async {
    // Fail fast only when we KNOW we're offline. Unknown/online go through.
    if (_connectivity.state is ConnectivityOffline) {
      throw const AppException(NetworkFailure());
    }

    try {
      return (await request()).data;
    } on DioException catch (e) {
      throw AppException(FailureMapper.fromDio(e));
    }
  }
}
