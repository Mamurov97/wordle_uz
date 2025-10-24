import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// The data model for a user.
@freezed
class UserModel with _$UserModel {
  /// Creates a new instance of [UserModel].
  const factory UserModel({
    required String id,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    String? email,
    @JsonKey(name: 'full_name') String? fullName,
  }) = _UserModel;

  /// Creates a new instance of [UserModel] from a [User] entity.
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      fullName: user.fullName,
      createdAt: user.createdAt,
    );
  }

  const UserModel._();

  /// Creates a new instance of [UserModel] from a JSON object.
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Converts this [UserModel] to a [User] entity.
  User toEntity() {
    return User(
      id: id,
      email: email,
      fullName: fullName,
      createdAt: createdAt,
    );
  }
}
