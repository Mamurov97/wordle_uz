import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wordle_uz/src/app/pages/splash_page.dart';
import 'package:wordle_uz/src/features/auth/presentation/pages/auth_page.dart';
import 'package:wordle_uz/src/features/auth/presentation/pages/profile_page.dart';
import 'package:wordle_uz/src/features/game/presentation/pages/game_page.dart';
import 'package:wordle_uz/src/features/game/presentation/pages/home_page.dart';
import 'package:wordle_uz/src/features/leaderboard/presentation/pages/leaderboard_page.dart';

/// Provides the [GoRouter] instance for the app.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/game/:levelId',
        name: 'game',
        builder: (context, state) {
          final levelId = int.parse(state.pathParameters['levelId']!);
          return GamePage(levelId: levelId);
        },
      ),
      GoRoute(
        path: '/game-word/:word',
        name: 'game-word',
        builder: (context, state) {
          final word = state.pathParameters['word']!;
          return GamePage.withSpecificWord(word: word);
        },
      ),
      GoRoute(
        path: '/leaderboard',
        name: 'leaderboard',
        builder: (context, state) => const LeaderboardPage(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfilePage(),
      ),
    ],
  );
});
