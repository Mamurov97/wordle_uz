import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/core/usecases/usecase.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word.dart';
import 'package:wordle_uz/src/features/game/domain/repositories/game_repository.dart';

/// A use case that gets a word for a given level.
class GetWordForLevel implements UseCase<Word, int> {
  /// Creates a new instance of [GetWordForLevel].
  const GetWordForLevel(this.repository);

  /// The game repository.
  final GameRepository repository;

  @override
  Future<Either<Failure, Word>> call(int level) async {
    if (level < 1 || level > 5) {
      return const Left(
        ValidationFailure("Level 1 dan 5 gacha bo'lishi kerak"),
      );
    }

    return repository.getRandomWordByLevel(level);
  }
}
