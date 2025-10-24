import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wordle_uz/src/features/game/data/repositories/game_progress_repository.dart';

/// Provides the [SharedPreferences] instance.
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

/// Provides the [GameProgressRepository] instance.
final gameProgressRepositoryProvider =
    Provider<GameProgressRepository?>((ref) {
  final prefsAsync = ref.watch(sharedPreferencesProvider);
  return prefsAsync.when(
    data: GameProgressRepositoryImpl.new,
    loading: () => null,
    error: (error, stack) => null,
  );
});




