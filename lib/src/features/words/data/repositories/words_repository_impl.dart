import 'package:dartz/dartz.dart';
import 'package:wordle_uz/src/core/errors/exceptions.dart';
import 'package:wordle_uz/src/core/errors/failures.dart';
import 'package:wordle_uz/src/features/words/data/datasources/words_remote_data_source.dart';
import 'package:wordle_uz/src/features/words/domain/entities/word.dart';
import 'package:wordle_uz/src/features/words/domain/repositories/words_repository.dart';

/// Implementation of [WordsRepository] that uses a remote data source.
class WordsRepositoryImpl implements WordsRepository {
  /// Creates a [WordsRepositoryImpl] with the given remote data source.
  const WordsRepositoryImpl(this._remoteDataSource);
  
  final WordsRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<Word>>> getWordsByLevel(int levelId) async {
    try {
      final wordModels = await _remoteDataSource.getWordsByLevel(levelId);
      final words = wordModels.map((model) => model.toEntity()).toList();
      return Right(words);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Word>> getRandomWordByLevel(int levelId) async {
    try {
      final wordModel = await _remoteDataSource.getRandomWordByLevel(levelId);
      return Right(wordModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Word>>> getAllWords() async {
    try {
      final wordModels = await _remoteDataSource.getAllWords();
      final words = wordModels.map((model) => model.toEntity()).toList();
      return Right(words);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<int, int>>> getWordCountsByLevel() async {
    try {
      final counts = await _remoteDataSource.getWordCountsByLevel();
      return Right(counts);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}



