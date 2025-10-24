import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';

part 'game_state.freezed.dart';

/// The status of the game.
enum GameStatus { 
  /// The game is currently being played.
  playing, 
  /// The game has been won.
  won, 
  /// The game has been lost.
  lost 
}

/// The state of the game.
@freezed
class GameState with _$GameState {
  /// Creates a new instance of [GameState].
  const factory GameState({
    /// The target word to guess.
    required String targetWord,
    /// The length of the target word.
    required int wordLength,
    /// The list of guesses made by the user.
    required List<WordGuess> guesses,
    /// The current guess being entered by the user.
    required String currentGuess,
    /// The number of attempts made by the user.
    required int attempts,
    /// The status of the game.
    required GameStatus gameStatus,
    /// Whether the game is currently loading.
    required bool isLoading,
  }) = _GameState;

  /// Creates the initial state of the game.
  factory GameState.initial() => const GameState(
        targetWord: '',
        wordLength: 5,
        guesses: [],
        currentGuess: '',
        attempts: 0,
        gameStatus: GameStatus.playing,
        isLoading: true,
      );
}



