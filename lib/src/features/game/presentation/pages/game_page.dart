import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wordle_uz/src/core/constants/app_constants.dart';
import 'package:wordle_uz/src/core/theme/app_theme.dart';
import 'package:wordle_uz/src/features/game/domain/entities/game_state.dart';
import 'package:wordle_uz/src/features/game/presentation/providers/game_provider.dart';
import 'package:wordle_uz/src/features/game/presentation/widgets/game_grid.dart';
import 'package:wordle_uz/src/features/game/presentation/widgets/uzbek_keyboard.dart';

/// A page that displays the Wordle game interface for a specific level.
class GamePage extends ConsumerWidget {
  /// Creates a [GamePage] for a specific level.
  const GamePage({required this.levelId, super.key}) : specificWord = null;

  /// Creates a [GamePage] with a specific word for testing or practice.
  const GamePage.withSpecificWord({required String word, super.key})
      : levelId = 0,
        specificWord = word;

  /// The level ID for this game.
  final int levelId;
  /// A specific word to use instead of getting a random word from the level.
  final String? specificWord;

  @override
  /// Builds the game page widget.
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = specificWord != null
        ? specificWordGameProvider(specificWord!)
        : gameProvider(levelId);
    final gameState = ref.watch(provider);
    final gameNotifier = ref.read(provider.notifier);

    ref.listen(provider.select((s) => s.gameStatus),
        (previous, next) {
      if (next == GameStatus.won || next == GameStatus.lost) {
        _showGameOverDialog(context, next == GameStatus.won, gameState.attempts,
            gameState.targetWord, ref, levelId);
      }
    });

    if (gameState.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Daraja $levelId'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(specificWord != null
            ? "So'z: ${specificWord!.toUpperCase()}"
            : 'Daraja $levelId'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          IconButton(
            onPressed: () => _showHelpDialog(context),
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                    'Urinish: ${gameState.attempts + 1}/${AppConstants.maxAttempts}'),
                Text('Daraja: $levelId'),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: GameGrid(
              guesses: gameState.guesses,
              currentGuess: gameState.currentGuess,
              maxAttempts: AppConstants.maxAttempts,
              wordLength: gameState.wordLength,
            ),
          ),
          Expanded(
            flex: 2,
            child: UzbekKeyboard(
              onKeyPressed: gameNotifier.onKeyPressed,
              guesses: gameState.guesses,
            ),
          ),
        ],
      ),
    );
  }

  void _showGameOverDialog(BuildContext context, bool won, int attempts,
      String word, WidgetRef ref, int levelId) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(won ? 'Tabriklaymiz!' : "O'yin tugadi"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              won ? Icons.emoji_events : Icons.sentiment_dissatisfied,
              size: 64,
              color: won ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              won
                  ? "Siz $attempts ta urinishda so'zni topdingiz!"
                  : "So'z: $word",
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.pop();
            },
            child: const Text('Bosh sahifa'),
          ),
          if (won)
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                final nextLevel = levelId + 1;
                if (nextLevel <= 5) {
                  context.pushReplacement('/game/$nextLevel');
                } else {
                  context.pop();
                }
              },
              child: const Text('Keyingi daraja'),
            ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Qoidalar'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("• 5 harfli so'zni toping"),
            Text('• 6 ta urinishingiz bor'),
            SizedBox(height: 16),
            Text('Ranglar:'),
            Row(
              children: [
                Icon(Icons.square, color: AppTheme.correctLetterColor),
                SizedBox(width: 8),
                Text("To'g'ri joy"),
              ],
            ),
            Row(
              children: [
                Icon(Icons.square, color: AppTheme.wrongPositionColor),
                SizedBox(width: 8),
                Text("Noto'g'ri joy"),
              ],
            ),
            Row(
              children: [
                Icon(Icons.square, color: AppTheme.wrongLetterColor),
                SizedBox(width: 8),
                Text("So'zda yo'q"),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tushundim'),
          ),
        ],
      ),
    );
  }
}
