import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/core/usecases/usecase.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/user.dart';
import 'package:wordle_uz/src/features/auth/domain/repositories/auth_repository.dart';

/// A use case that gets the current user.
class GetCurrentUser implements UseCase<User, NoParams> {
  /// Creates a new instance of [GetCurrentUser].
  const GetCurrentUser(this.repository);

  /// The repository used to access authentication data.
  final AuthRepository repository;

  @override
  Future<Either<Failure, User>> call(NoParams params) {
    return repository.getCurrentUser();
  }
}
