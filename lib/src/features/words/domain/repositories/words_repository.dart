import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/features/words/domain/entities/word.dart';

/// Repository interface for managing words.
abstract class WordsRepository {
  /// Gets all words for a specific level.
  Future<Either<Failure, List<Word>>> getWordsByLevel(int levelId);
  
  /// Gets a random word from a specific level.
  Future<Either<Failure, Word>> getRandomWordByLevel(int levelId);
  
  /// Gets all words from all levels.
  Future<Either<Failure, List<Word>>> getAllWords();
  
  /// Gets word counts grouped by level.
  Future<Either<Failure, Map<int, int>>> getWordCountsByLevel();
}



