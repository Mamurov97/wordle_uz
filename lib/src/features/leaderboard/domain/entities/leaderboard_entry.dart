import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_entry.freezed.dart';

/// A leaderboard entry representing a user's rank and score.
@freezed
class LeaderboardEntry with _$LeaderboardEntry {
  /// Creates a [LeaderboardEntry] with the given parameters.
  const factory LeaderboardEntry({
    required String userId,
    required String fullName,
    required int totalScore,
    required DateTime lastPlayed,
    @Default(0) int rank,
  }) = _LeaderboardEntry;
  
  const LeaderboardEntry._();
  
  /// Gets the display name for the user, with fallback for empty names.
  String get displayName => fullName.trim().isEmpty ? "Noma'lum" : fullName;
  /// Checks if the user has been active recently (within last 7 days).
  bool get isRecentlyActive {
    final now = DateTime.now();
    final difference = now.difference(lastPlayed);
    return difference.inDays <= 7; // Active if played within last week
  }
}



