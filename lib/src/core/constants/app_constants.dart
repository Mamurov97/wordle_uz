/// Contains constant values used throughout the app.
class AppConstants {
  AppConstants._();
  /// The maximum number of attempts per game.
  static const int maxAttempts = 6;
  /// The length of the word to guess.
  static const int wordLength = 5;
  /// The total number of levels.
  static const int levelsCount = 5;
  /// The number of words per level.
  static const int wordsPerLevel = 50;

  /// The URL of the Supabase project.
  static const String supabaseUrl = 'https://nuznhbccjglpqkkewjss.supabase.co';
  /// The anonymous key for the Supabase project.
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.'
      'eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im51em5oYmNjamdscHFra2V3anNzIiwi'
      'cm9sZSI6ImFub24iLCJpYXQiOjE3NTk4NTg4NjAsImV4cCI6MjA3NTQzNDg2MH0.'
      'WIPwZy3gDKExHzRd8fKuD_nWRYJFY89xWCfyxFnma4Q';

  /// The key for storing the user token.
  static const String userTokenKey = 'user_token';
  /// The key for storing user data.
  static const String userDataKey = 'user_data';
  /// The key for storing game progress.
  static const String gameProgressKey = 'game_progress';
  /// The key for storing the theme mode.
  static const String themeKey = 'theme_mode';

  /// The endpoint for fetching words.
  static const String wordsEndpoint = '/words';
  /// The endpoint for submitting game results.
  static const String gameResultsEndpoint = '/game_results';
  /// The endpoint for fetching the leaderboard.
  static const String leaderboardEndpoint = '/leaderboard';

  /// The layout of the Uzbek keyboard.
  static const List<List<String>> uzbekKeyboard = [
    ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
    ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
    ['Z', 'X', 'C', 'V', 'B', 'N', 'M', 'Oʻ', 'Gʻ'],
    ['SH', 'CH', 'Q'],
  ];
}
