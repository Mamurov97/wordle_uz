import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/features/game/domain/entities/game_result.dart';
import 'package:wordle_uz/src/features/game/domain/entities/level.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word.dart';

/// An abstract class for the game repository.
abstract class GameRepository {
  /// Returns a list of words for the given [level].
  Future<Either<Failure, List<Word>>> getWordsByLevel(int level);

  /// Returns a random word for the given [level].
  Future<Either<Failure, Word>> getRandomWordByLevel(int level);

  /// Submits the game result.
  Future<Either<Failure, GameResult>> submitGameResult(GameResult result);

  /// Returns a list of all levels.
  Future<Either<Failure, List<Level>>> getLevels();

  /// Returns a list of game results for the given [userId].
  Future<Either<Failure, List<GameResult>>> getUserGameResults(String userId);
}
