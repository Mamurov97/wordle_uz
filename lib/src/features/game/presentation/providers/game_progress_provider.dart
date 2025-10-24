import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wordle_uz/src/features/game/data/repositories/game_progress_repository.dart';
import 'package:wordle_uz/src/features/game/data/repositories/game_progress_repository_provider.dart';

/// A notifier that manages the game progress state.
class GameProgressNotifier extends StateNotifier<Set<String>> {
  /// Creates a [GameProgressNotifier] with the given repository.
  GameProgressNotifier(this._repository) : super(<String>{}) {
    if (_repository != null) {
      _loadProgress();
    }
  }

  final GameProgressRepository? _repository;

  Future<void> _loadProgress() async {
    final repository = _repository;
    if (repository != null) {
      state = await repository.getFoundWords();
    }
  }

  /// Marks a word as found and updates the state.
  Future<void> markWordAsFound(String word) async {
    final repository = _repository;
    if (repository != null) {
      await repository.markWordAsFound(word);
      state = {...state, word.toLowerCase()};
    }
  }

  /// Checks if a word has been found.
  bool isWordFound(String word) {
    return state.contains(word.toLowerCase());
  }

  /// Clears all progress data.
  Future<void> clearProgress() async {
    final repository = _repository;
    if (repository != null) {
      await repository.clearProgress();
      state = <String>{};
    }
  }
}

/// Provider for the game progress notifier.
final gameProgressProvider =
    StateNotifierProvider<GameProgressNotifier, Set<String>>((ref) {
  final repository = ref.watch(gameProgressRepositoryProvider);
  return GameProgressNotifier(repository);
});
