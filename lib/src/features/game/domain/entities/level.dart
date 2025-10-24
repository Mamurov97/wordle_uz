import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word.dart';

part 'level.freezed.dart';

/// A value object that represents a level in the game.
@freezed
class Level with _$Level {
  /// Creates a new instance of [Level].
  const factory Level({
    /// The level number.
    required int number,
    /// The list of words in the level.
    required List<Word> words,
    /// Whether the level is unlocked.
    @Default(false) bool isUnlocked,
    /// The number of completed words in the level.
    @Default(0) int completedWords,
  }) = _Level;

  const Level._();

  /// Returns true if the level is completed.
  bool get isCompleted => completedWords >= words.length;
  /// Returns the progress of the level.
  double get progress => words.isEmpty ? 0.0 : completedWords / words.length;
  /// Returns the number of remaining words in the level.
  int get remainingWords => words.length - completedWords;

  /// Returns true if the user can start the next level.
  bool get canStartNextLevel => isCompleted;
}
