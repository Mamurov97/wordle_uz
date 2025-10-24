import 'package:flutter_test/flutter_test.dart';
import 'package:wordle_uz/src/core/utils/game_logic.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';

void main() {
  group('GameLogic Tests', () {
    test('should handle 4-letter word OYOQ correctly', () {
      final result = GameLogic.checkGuess('OYOQ', 'OYOQ');
      
      expect(result.length, 4);
      expect(result[0].letter, 'O');
      expect(result[0].status, LetterStatus.correct);
      expect(result[1].letter, 'Y');
      expect(result[1].status, LetterStatus.correct);
      expect(result[2].letter, 'O');
      expect(result[2].status, LetterStatus.correct);
      expect(result[3].letter, 'Q');
      expect(result[3].status, LetterStatus.correct);
    });

    test('should handle 5-letter word KITOB correctly', () {
      final result = GameLogic.checkGuess('KITOB', 'KITOB');
      
      expect(result.length, 5);
      for (var i = 0; i < 5; i++) {
        expect(result[i].status, LetterStatus.correct);
      }
    });

    test('should handle 6-letter word correctly', () {
      final result = GameLogic.checkGuess('MAKTAB', 'MAKTAB');
      
      expect(result.length, 6);
      for (var i = 0; i < 6; i++) {
        expect(result[i].status, LetterStatus.correct);
      }
    });

    test('should handle wrong positions in 4-letter word', () {
      final result = GameLogic.checkGuess('QOYO', 'OYOQ');
      
      expect(result.length, 4);
      expect(result[0].letter, 'Q');
      expect(result[0].status, LetterStatus.wrongPosition);
      expect(result[1].letter, 'O');
      expect(result[1].status, LetterStatus.wrongPosition);
      expect(result[2].letter, 'Y');
      expect(result[2].status, LetterStatus.wrongPosition);
      expect(result[3].letter, 'O');
      expect(result[3].status, LetterStatus.wrongPosition);
    });
  });
}
