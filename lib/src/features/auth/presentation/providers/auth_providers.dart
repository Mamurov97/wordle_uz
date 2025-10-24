import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wordle_uz/src/core/utils/supabase_client.dart';
import 'package:wordle_uz/src/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:wordle_uz/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:wordle_uz/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/get_current_user.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:wordle_uz/src/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:wordle_uz/src/features/auth/presentation/providers/auth_state_notifier.dart';

/// Provides the [AuthRemoteDataSource] instance.
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(SupabaseClientManager.instance);
});

/// Provides the [AuthRepository] instance.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.read(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource);
});

/// Provides the [SignInWithEmail] use case.
final signInWithEmailProvider = Provider<SignInWithEmail>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return SignInWithEmail(repository);
});

/// Provides the [SignUpWithEmail] use case.
final signUpWithEmailProvider = Provider<SignUpWithEmail>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return SignUpWithEmail(repository);
});

/// Provides the [GetCurrentUser] use case.
final getCurrentUserProvider = Provider<GetCurrentUser>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return GetCurrentUser(repository);
});

/// Provides the [AuthStateNotifier] instance.
final authStateNotifierProvider =
    StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  final signInWithEmail = ref.read(signInWithEmailProvider);
  final signUpWithEmail = ref.read(signUpWithEmailProvider);
  final getCurrentUser = ref.read(getCurrentUserProvider);
  final repository = ref.read(authRepositoryProvider);

  return AuthStateNotifier(
    signInWithEmail: signInWithEmail,
    signUpWithEmail: signUpWithEmail,
    getCurrentUser: getCurrentUser,
    repository: repository,
  );
});

/// Provides a stream of the current user.
final currentUserProvider = StreamProvider((ref) {
  final repository = ref.read(authRepositoryProvider);
  return repository.authStateChanges;
});
