import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wordle_uz/src/core/constants/app_constants.dart';
import 'package:wordle_uz/src/core/utils/game_logic.dart';
import 'package:wordle_uz/src/features/game/domain/entities/game_state.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';
import 'package:wordle_uz/src/features/game/presentation/providers/game_progress_provider.dart';
import 'package:wordle_uz/src/features/words/presentation/providers/words_providers.dart';

/// A notifier that manages the game state and logic.
class GameNotifier extends StateNotifier<GameState> {
  /// Creates a [GameNotifier] with the given parameters.
  GameNotifier(this._ref, {required this.levelId, String? specificWord})
      : super(GameState.initial()) {
    if (specificWord != null) {
      _initializeWithSpecificWord(specificWord);
    } else {
      _initialize();
    }
  }

  final Ref _ref;
  /// The level ID for this game instance.
  final int levelId;

  Future<void> _initialize() async {
    state = state.copyWith(isLoading: true);
    final word = await _ref.read(wordForLevelProvider(levelId).future);
    state = state.copyWith(
      targetWord: word,
      wordLength: word.length,
      isLoading: false,
    );
  }

  void _initializeWithSpecificWord(String word) {
    state = state.copyWith(
      targetWord: word,
      wordLength: word.length,
      isLoading: false,
    );
  }

  /// Handles key press events for the game.
  void onKeyPressed(String key) {
    if (state.gameStatus != GameStatus.playing) return;

    if (key == 'BACKSPACE') {
      if (state.currentGuess.isNotEmpty) {
        state = state.copyWith(
            currentGuess:
                state.currentGuess.substring(0, state.currentGuess.length - 1));
      }
    } else if (key == 'ENTER') {
      if (state.currentGuess.length == state.wordLength) {
        _submitGuess();
      }
    } else if (state.currentGuess.length < state.wordLength) {
      state = state.copyWith(currentGuess: state.currentGuess + key);
    }
  }

  void _submitGuess() {
    final guess = state.currentGuess.toUpperCase();
    final results = GameLogic.checkGuess(guess, state.targetWord);

    final wordGuess = WordGuess(
      guess: guess,
      results: results,
    );

    final newGuesses = [...state.guesses, wordGuess];
    final newAttempts = state.attempts + 1;

    GameStatus newGameStatus;
    if (wordGuess.isCorrect) {
      newGameStatus = GameStatus.won;
      _ref
          .read(gameProgressProvider.notifier)
          .markWordAsFound(state.targetWord);
    } else if (newAttempts >= AppConstants.maxAttempts) {
      newGameStatus = GameStatus.lost;
    } else {
      newGameStatus = GameStatus.playing;
    }

    state = state.copyWith(
      guesses: newGuesses,
      attempts: newAttempts,
      gameStatus: newGameStatus,
      currentGuess: '',
    );
  }
}

/// Provider for the game notifier with level-based initialization.
final gameProvider =
    StateNotifierProvider.autoDispose.family<GameNotifier, GameState, int>(
  (ref, levelId) => GameNotifier(ref, levelId: levelId),
);

/// Provider for the game notifier with specific word initialization.
final specificWordGameProvider = StateNotifierProvider.autoDispose
    .family<GameNotifier, GameState, String>(
  (ref, word) => GameNotifier(ref, levelId: 0, specificWord: word),
);
