import 'package:flutter/material.dart';

/// The theme for the app.
class AppTheme {
  /// The primary color of the app.
  static const Color primaryColor = Color(0xFF667EEA);
  /// The secondary color of the app.
  static const Color secondaryColor = Color(0xFF764BA2);
  /// The accent color of the app.
  static const Color accentColor = Color(0xFFF093FB);
  /// The success color of the app.
  static const Color successColor = Color(0xFF4ECDC4);
  /// The warning color of the app.
  static const Color warningColor = Color(0xFFFFBE0B);
  /// The error color of the app.
  static const Color errorColor = Color(0xFFFF6B6B);

  /// The color for a correct letter.
  static const Color correctLetterColor = Color(0xFF6BCF7F);
  /// The color for a letter in the wrong position.
  static const Color wrongPositionColor = Color(0xFFFFD93D);
  /// The color for a wrong letter.
  static const Color wrongLetterColor = Color(0xFF6C7B7F);
  /// The color for an empty tile.
  static const Color emptyTileColor = Color(0xFFF8F9FA);
  /// The color for a keyboard key.
  static const Color keyboardKeyColor = Color(0xFFE9ECEF);

  // Gradient definitions
  /// Primary gradient for main elements
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
  );

  /// Secondary gradient for accent elements
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF093FB), Color(0xFFF5576C)],
  );

  /// Success gradient
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
  );

  /// Warning gradient
  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFBE0B), Color(0xFFFFA726)],
  );

  /// Game tile gradients
  static const LinearGradient correctGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6BCF7F), Color(0xFF4CAF50)],
  );

  static const LinearGradient wrongPositionGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD93D), Color(0xFFFFB300)],
  );

  static const LinearGradient wrongLetterGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C7B7F), Color(0xFF455A64)],
  );

  static const LinearGradient emptyTileGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF8F9FA), Color(0xFFE9ECEF)],
  );

  /// Level gradients for different difficulty levels
  static const List<LinearGradient> levelGradients = [
    LinearGradient(
      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFF093FB), Color(0xFFF5576C)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFFFBE0B), Color(0xFFFFA726)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFFF6B6B), Color(0xFFEE5A52)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];

  /// The light theme for the app.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
        tertiary: accentColor,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        iconTheme: const IconThemeData(
          color: primaryColor,
          size: 28,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          shadowColor: primaryColor.withOpacity(0.3),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 12,
        shadowColor: primaryColor.withOpacity(0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryColor.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        filled: true,
        fillColor: emptyTileColor,
      ),
    );
  }

  /// The dark theme for the app.
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
        secondary: secondaryColor,
        tertiary: accentColor,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: IconThemeData(
          color: accentColor,
          size: 28,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          shadowColor: accentColor.withOpacity(0.3),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 12,
        shadowColor: accentColor.withOpacity(0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: accentColor.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: accentColor, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        filled: true,
        fillColor: const Color(0xFF2A2A2A),
      ),
    );
  }

  /// Helper method to get gradient decoration
  static BoxDecoration getGradientDecoration(LinearGradient gradient,
      {double borderRadius = 16}) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: gradient.colors.first.withOpacity(0.3),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  /// Helper method to get card decoration with gradient border
  static BoxDecoration getCardDecoration({
    Color? backgroundColor,
    LinearGradient? borderGradient,
    double borderRadius = 20,
    double borderWidth = 2,
  }) {
    return BoxDecoration(
      color: backgroundColor ?? Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      border: borderGradient != null
          ? Border.all(
              color: Colors.transparent,
              width: borderWidth,
            )
          : null,
      boxShadow: [
        BoxShadow(
          color: (borderGradient?.colors.first ?? primaryColor)
              .withOpacity(0.1),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}
