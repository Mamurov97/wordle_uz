import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/core/usecases/usecase.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/email.dart';
import 'package:wordle_uz/src/features/auth/domain/repositories/auth_repository.dart';

/// The parameters for the [SignUpWithEmail] use case.
class SignUpWithEmailParams {
  /// Creates a new instance of [SignUpWithEmailParams].
  const SignUpWithEmailParams({
    required this.email,
    required this.password,
  });

  /// The email of the user.
  final Email email;
  /// The password of the user.
  final String password;
}

/// A use case that signs up a user with their email and password.
class SignUpWithEmail implements UseCase<void, SignUpWithEmailParams> {
  /// Creates a new instance of [SignUpWithEmail].
  const SignUpWithEmail(this.repository);

  /// The authentication repository.
  final AuthRepository repository;

  @override
  Future<Either<Failure, void>> call(SignUpWithEmailParams params) async {
    if (!params.email.isValid) {
      return const Left(
        ValidationFailure("Email manzili noto'g'ri formatda"),
      );
    }

    if (params.password.length < 6) {
      return const Left(
        ValidationFailure("Parol kamida 6 ta belgidan iborat bo'lishi kerak"),
      );
    }

    return repository.signUpWithEmail(params.email, params.password);
  }
}
