import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_name.freezed.dart';

/// A value object that represents a player name.
@freezed
class PlayerName with _$PlayerName {
  /// Creates a new instance of [PlayerName].
  const factory PlayerName({
    required String value,
  }) = _PlayerName;

  const PlayerName._();

  /// Returns true if the player name is valid.
  bool get isValid {
    final trimmed = value.trim();
    // Must have at least 2 characters and not exceed 50
    return trimmed.length >= 2 &&
        trimmed.length <= 50 &&
        !trimmed.contains(RegExp(r'[0-9!@#$%^&*(),.?":{}|<>]'));
  }

  /// Returns the formatted player name.
  String get formatted => value.trim();

  /// Returns the initials of the player name.
  String get initials {
    final parts = formatted
        .split(' ')
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  /// Tries to parse a string into a [PlayerName].
  static PlayerName? tryParse(String value) {
    final playerName = PlayerName(value: value);
    return playerName.isValid ? playerName : null;
  }
}
