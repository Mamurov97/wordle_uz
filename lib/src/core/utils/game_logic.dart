import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';

/// A utility class for game logic.
class GameLogic {
  /// Checks a guess against a target word and returns the results.
  static List<LetterResult> checkGuess(String guess, String targetWord) {
    final guessLetters = guess.toUpperCase().split('');
    final targetLetters = targetWord.toUpperCase().split('');
    final results = <LetterResult>[];
    final wordLength = targetWord.length;

    // Track used letters in target word
    final targetLetterCounts = <String, int>{};
    for (final letter in targetLetters) {
      targetLetterCounts[letter] = (targetLetterCounts[letter] ?? 0) + 1;
    }

    // First pass: mark correct positions
    final tempResults =
        List<LetterStatus>.filled(wordLength, LetterStatus.wrong);
    for (var i = 0; i < wordLength; i++) {
      if (guessLetters[i] == targetLetters[i]) {
        tempResults[i] = LetterStatus.correct;
        targetLetterCounts[guessLetters[i]] =
            targetLetterCounts[guessLetters[i]]! - 1;
      }
    }

    // Second pass: mark wrong positions
    for (var i = 0; i < wordLength; i++) {
      if (tempResults[i] != LetterStatus.correct) {
        final letter = guessLetters[i];
        if (targetLetterCounts.containsKey(letter) &&
            targetLetterCounts[letter]! > 0) {
          tempResults[i] = LetterStatus.wrongPosition;
          targetLetterCounts[letter] = targetLetterCounts[letter]! - 1;
        }
      }
    }

    // Create final results
    for (var i = 0; i < wordLength; i++) {
      results.add(LetterResult(
        letter: guessLetters[i],
        status: tempResults[i],
      ));
    }

    return results;
  }

  /// Checks if a word is a valid Uzbek word.
  static bool isValidUzbekWord(String word, {int? expectedLength}) {
    // Basic validation for Uzbek words
    if (expectedLength != null && word.length != expectedLength) return false;

    final uzbekPattern = RegExp(r'^[A-Z]+$');
    return uzbekPattern.hasMatch(word.toUpperCase());
  }

  /// Returns the state of the keyboard based on the guesses.
  static Map<String, LetterStatus> getKeyboardState(List<WordGuess> guesses) {
    final keyboardState = <String, LetterStatus>{};

    for (final guess in guesses) {
      for (final letterResult in guess.results) {
        final letter = letterResult.letter;
        final status = letterResult.status;

        if (status == LetterStatus.correct) {
          keyboardState[letter] = LetterStatus.correct;
        } else if (status == LetterStatus.wrongPosition &&
            keyboardState[letter] != LetterStatus.correct) {
          keyboardState[letter] = LetterStatus.wrongPosition;
        } else if (status == LetterStatus.wrong &&
            !keyboardState.containsKey(letter)) {
          keyboardState[letter] = LetterStatus.wrong;
        }
      }
    }

    return keyboardState;
  }
}
