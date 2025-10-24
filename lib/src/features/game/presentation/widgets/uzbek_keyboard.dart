import 'package:flutter/material.dart';
import 'package:wordle_uz/src/core/constants/app_constants.dart';
import 'package:wordle_uz/src/core/theme/app_theme.dart';
import 'package:wordle_uz/src/core/utils/game_logic.dart';
import 'package:wordle_uz/src/features/game/domain/entities/word_guess.dart';

/// A widget that displays an Uzbek keyboard for the game.
class UzbekKeyboard extends StatelessWidget {
  /// Creates an [UzbekKeyboard] with the given parameters.
  const UzbekKeyboard({
    required this.onKeyPressed,
    required this.guesses,
    super.key,
  });

  /// Callback function called when a key is pressed.
  final void Function(String) onKeyPressed;
  /// The list of completed guesses to determine key states.
  final List<WordGuess> guesses;

  @override
  Widget build(BuildContext context) {
    final keyboardState = GameLogic.getKeyboardState(guesses);

    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          ...AppConstants.uzbekKeyboard
              .map((row) => _buildKeyboardRow(row, keyboardState)),
          _buildActionRow(),
        ],
      ),
    );
  }

  Widget _buildKeyboardRow(
      List<String> keys, Map<String, LetterStatus> keyboardState) {
    return Expanded(
      child: Row(
        children: keys.map((key) {
          LinearGradient gradient = AppTheme.emptyTileGradient;
          var textColor = AppTheme.primaryColor;
          
          if (keyboardState.containsKey(key)) {
            switch (keyboardState[key]) {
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
              case null:
                gradient = AppTheme.emptyTileGradient;
                textColor = AppTheme.primaryColor;
            }
          }

          return Expanded(
            child: Container(
              margin: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: gradient.colors.first.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onKeyPressed(key),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Center(
                      child: Text(
                        key,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionRow() {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.all(3),
              decoration: AppTheme.getGradientDecoration(
                AppTheme.successGradient,
                borderRadius: 8,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onKeyPressed('ENTER'),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    constraints: const BoxConstraints(minHeight: 48),
                    child: const Center(
                      child: Text(
                        'KIRISH',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.all(3),
              decoration: AppTheme.getGradientDecoration(
                const LinearGradient(
                  colors: [Color(0xFFFF6B6B), Color(0xFFEE5A52)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: 8,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onKeyPressed('BACKSPACE'),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    constraints: const BoxConstraints(minHeight: 48),
                    child: const Center(
                      child: Icon(
                        Icons.backspace,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



