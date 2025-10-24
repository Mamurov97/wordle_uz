import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wordle_uz/src/app/app.dart';
import 'package:wordle_uz/src/core/utils/supabase_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local storage
  await Hive.initFlutter();
  
  // Initialize Supabase (you need to add your credentials)
  try {
    await SupabaseClientManager.initialize();
  } catch (e) {
    // For demo purposes, continue without Supabase
    debugPrint('Supabase initialization failed: $e');
  }
  
  runApp(
    const ProviderScope(
      child: WordleUzApp(),
    ),
  );
}
