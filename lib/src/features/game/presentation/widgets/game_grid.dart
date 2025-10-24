import 'package:flutter/material.dart';
import 'package:wordle_uz/src/core/theme/app_theme.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';

/// A widget that displays the game grid with guesses and current input.
class GameGrid extends StatelessWidget {
  /// Creates a [GameGrid] with the given parameters.
  const GameGrid({required this.guesses, required this.currentGuess, required this.maxAttempts, required this.wordLength, super.key});

  /// The list of completed guesses.
  final List<WordGuess> guesses;

  /// The current guess being typed.
  final String currentGuess;

  /// The maximum number of attempts allowed.
  final int maxAttempts;

  /// The length of words in this game.
  final int wordLength;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(maxAttempts, (row) {
          return Expanded(
            child: Row(
              children: List.generate(wordLength, (col) {
                return Expanded(
                  child: Container(margin: const EdgeInsets.all(2), child: _buildTile(row, col)),
                );
              }),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTile(int row, int col) {
    var letter = '';
    LinearGradient? gradient;
    var textColor = Colors.black;
    var isActive = false;

    if (row < guesses.length) {
      // Completed guess
      final guess = guesses[row];
      if (col < guess.results.length) {
        final result = guess.results[col];
        letter = result.letter;

        switch (result.status) {
          case LetterStatus.correct:
            gradient = AppTheme.correctGradient;
            textColor = Colors.white;
          case LetterStatus.wrongPosition:
            gradient = AppTheme.wrongPositionGradient;
            textColor = Colors.white;
          case LetterStatus.wrong:
            gradient = AppTheme.wrongLetterGradient;
            textColor = Colors.white;
          case LetterStatus.empty:
            gradient = AppTheme.emptyTileGradient;
            textColor = AppTheme.primaryColor;
        }
      }
    } else if (row == guesses.length) {
      // Current guess row
      if (col < currentGuess.length) {
        letter = currentGuess[col];
        gradient = AppTheme.primaryGradient;
        textColor = Colors.white;
        isActive = true;
      } else {
        gradient = AppTheme.emptyTileGradient;
        textColor = AppTheme.primaryColor;
      }
    } else {
      // Empty future rows
      gradient = AppTheme.emptyTileGradient;
      textColor = AppTheme.primaryColor;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        border: isActive ? Border.all(color: Colors.white, width: 3) : null,
        boxShadow: [BoxShadow(color: (gradient?.colors.first ?? AppTheme.primaryColor).withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            letter,
            key: ValueKey('$row-$col-$letter'),
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
          ),
        ),
      ),
    );
  }
}
