import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wordle_uz/src/app/router/app_router.dart';
import 'package:wordle_uz/src/core/theme/app_theme.dart';

/// The main application widget.
class WordleUzApp extends ConsumerWidget {
  /// Creates a new instance of [WordleUzApp].
  const WordleUzApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'WordleUz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
