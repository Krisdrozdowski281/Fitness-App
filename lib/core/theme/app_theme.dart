import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryNeonBlue = Color(0xFF00F0FF);
  static const Color primaryNeonGreen = Color(0xFF39FF14);
  static const Color primaryNeonPink = Color(0xFFFF00FF);
  static const Color darkBackground = Color(0xFF0A0A0E);
  static const Color surfaceBackground = Color(0xFF14141A);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: primaryNeonBlue,
        secondary: primaryNeonGreen,
        surface: surfaceBackground,
      ),
      fontFamily: 'Roboto', // Default modern font type
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
        displayMedium: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: Colors.white70),
        bodyMedium: TextStyle(color: Colors.white60),
      ),
      useMaterial3: true,
    );
  }
}
