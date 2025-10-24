/// Represents an exception that occurs on the server.
class ServerException implements Exception {
  /// Creates a new instance of [ServerException].
  const ServerException(this.message);
  /// The error message.
  final String message;
}

/// Represents an exception that occurs due to a network error.
class NetworkException implements Exception {
  /// Creates a new instance of [NetworkException].
  const NetworkException(this.message);
  /// The error message.
  final String message;
}

/// Represents an exception that occurs during authentication.
class AuthException implements Exception {
  /// Creates a new instance of [AuthException].
  const AuthException(this.message);
  /// The error message.
  final String message;
}

/// Represents an exception that occurs when accessing the cache.
class CacheException implements Exception {
  /// Creates a new instance of [CacheException].
  const CacheException(this.message);
  /// The error message.
  final String message;
}

/// Represents an exception that occurs during validation.
class ValidationException implements Exception {
  /// Creates a new instance of [ValidationException].
  const ValidationException(this.message);
  /// The error message.
  final String message;
}

/// Represents an exception that occurs during gameplay.
class GameException implements Exception {
  /// Creates a new instance of [GameException].
  const GameException(this.message);
  /// The error message.
  final String message;
}
