import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_exception.dart';
import 'failure.dart';

/// A centralized error handling function for Supabase operations.
/// 
/// Usage:
/// ```dart
/// return guardSupabase(() async {
///   return await supabase.auth.signInWithPassword(
///     email: email,
///     password: password,
///   );
/// });
/// ```
Future<T> guardSupabase<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on AppException {
    rethrow;
  } on AuthRetryableFetchException {
    throw const AppException(NetworkFailure());
  } on AuthException catch (e) {
    throw AppException(_mapAuth(e));
  } on PostgrestException catch (e) {
    throw AppException(_mapPostgrest(e));
  } on StorageException catch (e) {
    throw AppException(CacheFailure(cause: e));
  } on SocketException catch (e) {
    throw AppException(NetworkFailure(cause: e));
  } on TimeoutException {
    throw const AppException(NetworkFailure());
  }
}

Failure _mapAuth(AuthException e) => switch (e.code) {
  'invalid_credentials' => const InvalidCredentialsFailure(),
  'user_already_exists' => const EmailAlreadyInUseFailure(),
  'email_not_confirmed' => const EmailNotConfirmedFailure(),
  _ => const UnknownFailure(),
};

Failure _mapPostgrest(PostgrestException e) => switch (e.code) {
  '23P01' => const SlotTakenFailure(), // exclusion violation
  'PGRST116' => const NotFoundFailure(), // .single() لقى 0 rows
  _ => const ServerFailure(),
};
