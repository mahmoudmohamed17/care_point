import 'package:dio/dio.dart';

import 'failure.dart';

abstract class FailureMapper {
  static Failure fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.cancel:
        return const CancelledFailure();
      case DioExceptionType.badResponse:
        return _fromResponse(e.response);
      default:
        return const UnknownFailure();
    }
  }

  static Failure _fromResponse(Response<dynamic>? res) {
    final code = res?.statusCode;

    if (code == 401) return const UnauthorizedFailure();
    return const ServerFailure();
  }
}
