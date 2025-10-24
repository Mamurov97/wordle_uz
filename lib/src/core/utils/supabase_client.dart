import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wordle_uz/src/core/constants/app_constants.dart';

/// A manager for the Supabase client.
class SupabaseClientManager {
  static SupabaseClient? _instance;

  /// Returns the Supabase client instance.
  static SupabaseClient get instance {
    if (_instance == null) {
      throw Exception(
        'Supabase client not initialized. Call initialize() first.',
      );
    }
    return _instance!;
  }

  /// Initializes the Supabase client.
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
    _instance = Supabase.instance.client;
  }

  /// Returns true if the Supabase client is initialized.
  static bool get isInitialized => _instance != null;
}
