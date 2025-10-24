import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wordle_uz/src/core/errors/exceptions.dart' as app_exceptions;
import 'package:wordle_uz/src/features/auth/data/models/user_model.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/email.dart';

/// An abstract class for remote authentication data source.
abstract class AuthRemoteDataSource {
  /// Signs in a user with the given [email] and [password].
  Future<void> signInWithEmail(Email email, String password);
  /// Signs up a user with the given [email] and [password].
  Future<void> signUpWithEmail(Email email, String password);
  /// Returns the current user.
  Future<UserModel> getCurrentUser();
  /// Signs out the current user.
  Future<void> signOut();
  /// Updates the profile of the current user.
  Future<UserModel> updateProfile(String fullName);
  /// A stream of the authentication state changes.
  Stream<UserModel?> get authStateChanges;
}

/// The implementation of the [AuthRemoteDataSource].
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  /// Creates a new instance of [AuthRemoteDataSourceImpl].
  const AuthRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<void> signInWithEmail(Email email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email.normalized,
        password: password,
      );

      if (response.user == null) {
        throw const app_exceptions.AuthException(
          "Email yoki parol noto'g'ri",
        );
      }
    } on AuthException catch (e) {
      throw app_exceptions.AuthException(e.message);
    } catch (e) {
      throw app_exceptions.ServerException(e.toString());
    }
  }

  @override
  Future<void> signUpWithEmail(Email email, String password) async {
    try {
      final response = await _client.auth.signUp(
        email: email.normalized,
        password: password,
      );

      if (response.user == null) {
        throw const app_exceptions.AuthException(
          "Ro'yxatdan o'tish muvaffaqiyatsiz",
        );
      }
    } on AuthException catch (e) {
      throw app_exceptions.AuthException(e.message);
    } catch (e) {
      throw app_exceptions.ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) {
        throw const app_exceptions.AuthException('Foydalanuvchi topilmadi');
      }

      return UserModel(
        id: user.id,
        email: user.email,
        fullName: user.userMetadata?['full_name'] as String? ?? '',
        createdAt: DateTime.parse(user.createdAt),
      );
    } catch (e) {
      throw app_exceptions.ServerException(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } catch (e) {
      throw app_exceptions.ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> updateProfile(String fullName) async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) {
        throw const app_exceptions.AuthException('Foydalanuvchi topilmadi');
      }

      await _client.auth.updateUser(
        UserAttributes(
          data: {'full_name': fullName},
        ),
      );

      return UserModel(
        id: user.id,
        email: user.email,
        fullName: fullName,
        createdAt: DateTime.parse(user.createdAt),
      );
    } catch (e) {
      throw app_exceptions.ServerException(e.toString());
    }
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return _client.auth.onAuthStateChange.map((data) {
      final user = data.session?.user;
      if (user == null) return null;

      return UserModel(
        id: user.id,
        email: user.email,
        fullName: user.userMetadata?['full_name'] as String? ?? '',
        createdAt: DateTime.parse(user.createdAt),
      );
    });
  }
}
