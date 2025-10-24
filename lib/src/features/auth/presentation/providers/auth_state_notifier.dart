import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wordle_uz/src/core/usecases/usecase.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/email.dart';
import 'package:wordle_uz/src/features/auth/domain/entities/user.dart';
import 'package:wordle_uz/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/get_current_user.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/sign_up_with_email.dart';

part 'auth_state_notifier.freezed.dart';

/// The state of the authentication.
@freezed
class AuthState with _$AuthState {
  /// The initial state.
  const factory AuthState.initial() = _Initial;
  /// The loading state.
  const factory AuthState.loading() = _Loading;
  /// The authenticated state.
  const factory AuthState.authenticated(User user) = _Authenticated;
  /// The unauthenticated state.
  const factory AuthState.unauthenticated() = _Unauthenticated;
  /// The error state.
  const factory AuthState.error(String message) = _Error;
}

/// The notifier for the authentication state.
class AuthStateNotifier extends StateNotifier<AuthState> {
  /// Creates a new instance of [AuthStateNotifier].
  AuthStateNotifier({
    required this.signInWithEmail,
    required this.signUpWithEmail,
    required this.getCurrentUser,
    required this.repository,
  }) : super(const AuthState.initial()) {
    _init();
  }

  /// The use case for signing in with email.
  final SignInWithEmail signInWithEmail;
  /// The use case for signing up with email.
  final SignUpWithEmail signUpWithEmail;
  /// The use case for getting the current user.
  final GetCurrentUser getCurrentUser;
  /// The authentication repository.
  final AuthRepository repository;

  void _init() {
    repository.authStateChanges.listen((user) {
      if (user != null) {
        state = AuthState.authenticated(user);
      } else {
        state = const AuthState.unauthenticated();
      }
    });
  }

  /// Signs in a user with the given [email] and [password].
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    state = const AuthState.loading();

    final emailObj = Email(value: email);
    final params = SignInWithEmailParams(email: emailObj, password: password);
    final result = await signInWithEmail(params);

    result.fold(
      (failure) => state = AuthState.error(failure.message),
      (_) {
        // Auth state will be updated automatically by the stream
      },
    );
  }

  /// Signs up a user with the given [email] and [password].
  Future<void> signUpWithEmailAndPassword(String email, String password) async {
    state = const AuthState.loading();

    final emailObj = Email(value: email);
    final params = SignUpWithEmailParams(email: emailObj, password: password);
    final result = await signUpWithEmail(params);

    result.fold(
      (failure) => state = AuthState.error(failure.message),
      (_) {
        // Auth state will be updated automatically by the stream
      },
    );
  }

  /// Updates the profile of the current user.
  Future<void> updateUserProfile(String fullName) async {
    state = const AuthState.loading();

    final result = await repository.updateProfile(fullName);

    result.fold(
      (failure) => state = AuthState.error(failure.message),
      (user) => state = AuthState.authenticated(user),
    );
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    await repository.signOut();
    // Auth state will be updated automatically by the stream
  }

  /// Checks the authentication status of the user.
  Future<void> checkAuthStatus() async {
    final result = await getCurrentUser(const NoParams());

    result.fold(
      (failure) => state = const AuthState.unauthenticated(),
      (user) => state = AuthState.authenticated(user),
    );
  }
}
