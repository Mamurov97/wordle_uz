import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wordle_uz/src/core/utils/supabase_client.dart';
import 'package:wordle_uz/src/features/words/data/datasources/words_remote_data_source.dart';
import 'package:wordle_uz/src/features/words/data/repositories/words_repository_impl.dart';
import 'package:wordle_uz/src/features/words/domain/repositories/words_repository.dart';
import 'package:wordle_uz/src/features/words/domain/usecases/get_word_for_level.dart';

/// Provider for the words remote data source.
final wordsRemoteDataSourceProvider = Provider<WordsRemoteDataSource>((ref) {
  return WordsRemoteDataSourceImpl(SupabaseClientManager.instance);
});

/// Provider for the words repository.
final wordsRepositoryProvider = Provider<WordsRepository>((ref) {
  final remoteDataSource = ref.read(wordsRemoteDataSourceProvider);
  return WordsRepositoryImpl(remoteDataSource);
});

/// Provider for the get word for level use case.
final getWordForLevelProvider = Provider<GetWordForLevel>((ref) {
  final repository = ref.read(wordsRepositoryProvider);
  return GetWordForLevel(repository);
});

/// Provider that gets a word for a specific level.
final wordForLevelProvider =
    FutureProvider.family<String, int>((ref, levelId) async {
  final getWordForLevel = ref.read(getWordForLevelProvider);
  final result = await getWordForLevel(GetWordForLevelParams(levelId: levelId));
  
  return result.fold(
    (failure) => throw Exception(failure.message),
    (word) => word.word,
  );
});

/// Provider that gets word counts grouped by level.
final wordCountsByLevelProvider = FutureProvider<Map<int, int>>((ref) async {
  final repository = ref.read(wordsRepositoryProvider);
  final result = await repository.getWordCountsByLevel();
  
  return result.fold(
    (failure) => throw Exception(failure.message),
    (counts) => counts,
  );
});

/// Provider that gets all words from all levels.
final allWordsProvider = FutureProvider((ref) async {
  final repository = ref.read(wordsRepositoryProvider);
  final result = await repository.getAllWords();
  
  return result.fold(
    (failure) => throw Exception(failure.message),
    (words) => words,
  );
});



