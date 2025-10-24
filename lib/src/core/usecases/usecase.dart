import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';

/// A use case that returns a [Future].
abstract class UseCase<T, P> {
  /// Executes the use case.
  Future<Either<Failure, T>> call(P params);
}

/// A use case that returns a value synchronously.
abstract class UseCaseSync<T, P> {
  /// Executes the use case.
  Either<Failure, T> call(P params);
}

/// A class that represents no parameters for a use case.
class NoParams {
  /// Creates a new instance of [NoParams].
  const NoParams();
}
