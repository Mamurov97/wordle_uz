import 'package:shared_preferences/shared_preferences.dart';

/// An abstract class for the game progress repository.
abstract class GameProgressRepository {
  /// Returns the set of found words.
  Future<Set<String>> getFoundWords();

  /// Marks a word as found.
  Future<void> markWordAsFound(String word);

  /// Clears the game progress.
  Future<void> clearProgress();
}

/// The implementation of the [GameProgressRepository].
class GameProgressRepositoryImpl implements GameProgressRepository {
  /// Creates a new instance of [GameProgressRepositoryImpl].
  GameProgressRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;
  static const String _keyFoundWords = 'found_words';

  @override
  Future<Set<String>> getFoundWords() async {
    try {
      final foundWords = _prefs.getStringList(_keyFoundWords) ?? [];
      return foundWords.toSet();
    } catch (e) {
      return <String>{};
    }
  }

  @override
  Future<void> markWordAsFound(String word) async {
    try {
      final foundWords = await getFoundWords();
      final newWords = {...foundWords, word.toLowerCase()};
      await _prefs.setStringList(_keyFoundWords, newWords.toList());
    } catch (e) {
      // Handle error
    }
  }

  @override
  Future<void> clearProgress() async {
    try {
      await _prefs.remove(_keyFoundWords);
    } catch (e) {
      // Handle error
    }
  }
}
