import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_result.freezed.dart';

/// A value object that represents the result of a game.
@freezed
class GameResult with _$GameResult {
  /// Creates a new instance of [GameResult].
  const factory GameResult({
    required String id,
    required String word,
    required int attempts,
    required bool success,
    required DateTime createdAt,
    String? userId,
  }) = _GameResult;

  const GameResult._();

  /// Returns the score for the game.
  int get score {
    if (!success) return 0;
    // Score based on attempts: 6 points for 1 attempt, 5 for 2, etc.
    return 7 - attempts;
  }

  /// Returns true if the result is for a guest user.
  bool get isGuestResult => userId == null;
}
