import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import 'app_exception.dart';
import 'failure.dart';

typedef Result<T> = Either<Failure, T>;

abstract class ApiCallHandler {
  static Future<Result<T>> run<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppException catch (e) {
      return Left(e.failure);
    } on FormatException catch (e) {
      _log(e);
      return const Left(ParsingFailure());
    } on TypeError catch (e) {
      // typically a fromJson cast failing on unexpected data
      _log(e);
      return const Left(ParsingFailure());
    } catch (e) {
      _log(e);
      return const Left(UnknownFailure());
    }
  }

  static void _log(Object e) {
    if (kDebugMode) debugPrint('ApiCallHandler: $e');
  }
}
