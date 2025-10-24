import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_guess.freezed.dart';

/// The status of a letter in a guess.
enum LetterStatus {
  /// The letter is not yet guessed.
  empty,
  /// The letter is in the correct position.
  correct,
  /// The letter is in the word but in the wrong position.
  wrongPosition,
  /// The letter is not in the word.
  wrong,
}

/// A value object that represents the result of a single letter guess.
@freezed
class LetterResult with _$LetterResult {
  /// Creates a new instance of [LetterResult].
  const factory LetterResult({
    /// The letter that was guessed.
    required String letter,
    /// The status of the guess.
    required LetterStatus status,
  }) = _LetterResult;
}

/// A value object that represents a word guess.
@freezed
class WordGuess with _$WordGuess {
  /// Creates a new instance of [WordGuess].
  const factory WordGuess({
    /// The guessed word.
    required String guess,
    /// The results of the guess.
    required List<LetterResult> results,
  }) = _WordGuess;

  const WordGuess._();

  /// Creates an empty guess.
  factory WordGuess.empty() {
    return WordGuess(
      guess: '',
      results: List.generate(
        5,
        (index) => const LetterResult(letter: '', status: LetterStatus.empty),
      ),
    );
  }

  /// Creates a guess from a string.
  factory WordGuess.fromString(String word) {
    final letters = word.toUpperCase().split('');
    final results = letters
        .map((letter) =>
            LetterResult(letter: letter, status: LetterStatus.empty),)
        .toList();

    return WordGuess(guess: word.toUpperCase(), results: results);
  }

  /// Returns true if the guess is correct.
  bool get isCorrect =>
      results.every((result) => result.status == LetterStatus.correct);
  /// Returns true if the guess is empty.
  bool get isEmpty => guess.trim().isEmpty;
  /// Returns true if the guess is valid.
  bool get isValid => guess.length == 5;
}
