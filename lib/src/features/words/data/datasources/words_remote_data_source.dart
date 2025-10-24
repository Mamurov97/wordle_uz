import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wordle_uz/src/core/errors/exceptions.dart';
import 'package:wordle_uz/src/features/words/data/models/word_model.dart';

/// Abstract data source for fetching words from a remote source.
abstract class WordsRemoteDataSource {
  /// Gets all words for a specific level.
  Future<List<WordModel>> getWordsByLevel(int levelId);
  /// Gets a random word from a specific level.
  Future<WordModel> getRandomWordByLevel(int levelId);
  /// Gets all words from all levels.
  Future<List<WordModel>> getAllWords();
  /// Gets the count of words grouped by level.
  Future<Map<int, int>> getWordCountsByLevel();
}

/// Implementation of [WordsRemoteDataSource] using Supabase.
class WordsRemoteDataSourceImpl implements WordsRemoteDataSource {
  /// Creates a [WordsRemoteDataSourceImpl] with the given Supabase client.
  const WordsRemoteDataSourceImpl(this._client);
  
  final SupabaseClient _client;

  @override
  Future<List<WordModel>> getWordsByLevel(int levelId) async {
    try {
      final response = await _client
          .from('words')
          .select()
          .eq('level', levelId);
      
      return (response as List)
          .map((json) => WordModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<WordModel> getRandomWordByLevel(int levelId) async {
    try {
      final words = await getWordsByLevel(levelId);
      
      if (words.isEmpty) {
        throw const ServerException("Bu daraja uchun so'z topilmadi");
      }
      
      words.shuffle();
      return words.first;
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<WordModel>> getAllWords() async {
    try {
      final response = await _client
          .from('words')
          .select()
          .order('level');
      
      return (response as List)
          .map((json) => WordModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<Map<int, int>> getWordCountsByLevel() async {
    try {
      final response = await _client
          .from('words')
          .select('level');
      
      final data = response as List;
      final counts = <int, int>{};
      
      for (final item in data) {
        final level = (item as Map<String, dynamic>)['level'] as int;
        counts[level] = (counts[level] ?? 0) + 1;
      }
      
      return counts;
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}



