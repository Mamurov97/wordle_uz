import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Represents a failure that can occur in the app.
@freezed
class Failure with _$Failure {
  /// A failure that occurs on the server.
  const factory Failure.serverFailure(String message) = ServerFailure;
  /// A failure that occurs due to a network error.
  const factory Failure.networkFailure(String message) = NetworkFailure;
  /// A failure that occurs during authentication.
  const factory Failure.authFailure(String message) = AuthFailure;
  /// A failure that occurs when accessing the cache.
  const factory Failure.cacheFailure(String message) = CacheFailure;
  /// A failure that occurs during validation.
  const factory Failure.validationFailure(String message) = ValidationFailure;
  /// A failure that occurs during gameplay.
  const factory Failure.gameFailure(String message) = GameFailure;
  /// An unknown failure.
  const factory Failure.unknown(String message) = UnknownFailure;
}
