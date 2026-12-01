import 'package:equatable/equatable.dart';

/// Base class for all domain-level failures.
///
/// [message] is an English fallback for logs/debugging only.
/// User-facing text must come from localization (see failure_l10n.dart).
sealed class Failure extends Equatable {
  const Failure(this.message, {this.cause});

  final String message;

  /// Original error, kept for logging. Not part of equality.
  final Object? cause;

  @override
  List<Object?> get props => [message];
}

// Connectivity
class NetworkFailure extends Failure {
  const NetworkFailure({super.cause}) : super('No internet connection.');
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({super.cause}) : super('Connection timed out.');
}

class CancelledFailure extends Failure {
  const CancelledFailure({super.cause}) : super('Request cancelled.');
}

// Auth
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.cause}) : super('Session expired.');
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({super.cause}) : super('Permission denied.');
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure({super.cause}) : super('Invalid email or password.');
}

class EmailAlreadyInUseFailure extends Failure {
  const EmailAlreadyInUseFailure({super.cause}) : super('Email already registered.');
}

class EmailNotConfirmedFailure extends Failure {
  const EmailNotConfirmedFailure({super.cause}) : super('Email not confirmed.');
}

// Data
class NotFoundFailure extends Failure {
  const NotFoundFailure({super.cause}) : super('Resource not found.');
}

class ConflictFailure extends Failure {
  const ConflictFailure({super.cause}) : super('Conflicting data.');
}

class ParsingFailure extends Failure {
  const ParsingFailure({super.cause}) : super('Unexpected data format.');
}

class StorageFailure extends Failure {
  const StorageFailure({super.cause}) : super('File operation failed.');
}

class CacheFailure extends Failure {
  const CacheFailure({super.cause}) : super('Local storage error.');
}

// Fallback
class ServerFailure extends Failure {
  const ServerFailure({super.cause}) : super('Server error.');
}

class UnknownFailure extends Failure {
  const UnknownFailure({super.cause}) : super('Something went wrong.');
}

// ───────────── Project-specific (CarePoint) ─────────────
// Add per-project failures here. Delete this section when copying to a new project.
class SlotTakenFailure extends Failure {
  const SlotTakenFailure({super.cause}) : super('This time slot is already booked.');
}
