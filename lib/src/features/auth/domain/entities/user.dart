import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

/// A value object that represents a user.
@freezed
class User with _$User {
  /// Creates a new instance of [User].
  const factory User({
    required String id,
    required DateTime createdAt,
    String? email,
    String? fullName,
  }) = _User;

  const User._();

  /// Returns true if the user is authenticated.
  bool get isAuthenticated => email != null;
  /// Returns true if the user has a profile.
  bool get hasProfile => fullName != null && fullName!.isNotEmpty;
  /// Returns true if the user can participate in the leaderboard.
  bool get canParticipateInLeaderboard => isAuthenticated && hasProfile;
}
