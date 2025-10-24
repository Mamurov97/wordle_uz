import 'package:dartz/dartz.dart';

import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/email.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/user.dart';

/// An abstract class for the authentication repository.
abstract class AuthRepository {
  /// Signs in a user with the given [email] and [password].
  Future<Either<Failure, void>> signInWithEmail(Email email, String password);

  /// Signs up a user with the given [email] and [password].
  Future<Either<Failure, void>> signUpWithEmail(Email email, String password);

  /// Returns the current user.
  Future<Either<Failure, User>> getCurrentUser();

  /// Signs out the current user.
  Future<Either<Failure, void>> signOut();

  /// Updates the profile of the current user.
  Future<Either<Failure, User>> updateProfile(String fullName);

  /// A stream of the authentication state changes.
  Stream<User?> get authStateChanges;
}
