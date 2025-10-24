import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/core/usecases/usecase.dart';
import 'package:wordle_uz/src/features/words/domain/entities/word.dart';
import 'package:wordle_uz/src/features/words/domain/repositories/words_repository.dart';

/// Use case for getting a random word from a specific level.
class GetWordForLevel implements UseCase<Word, GetWordForLevelParams> {
  /// Creates a new instance of [GetWordForLevel].
  const GetWordForLevel(this.repository);
  
  /// The words repository.
  final WordsRepository repository;

  @override
  Future<Either<Failure, Word>> call(GetWordForLevelParams params) async {
    return repository.getRandomWordByLevel(params.levelId);
  }
}

/// Parameters for the GetWordForLevel use case.
class GetWordForLevelParams {
  /// Creates a new instance of [GetWordForLevelParams].
  const GetWordForLevelParams({required this.levelId});
  
  /// The level ID to get a word from.
  final int levelId;
}



