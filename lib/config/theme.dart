import 'package:flutter/material.dart';

/// App theme configuration
class AppTheme {
  static const Color primaryColor = Color(0xFFE50914);
  static const Color secondaryColor = Color(0xFFB20710);
  static const Color backgroundColor = Color(0xFF000000);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontFamily: 'Roboto'),
        bodyMedium: TextStyle(fontFamily: 'Roboto'),
      ),
    );
  }
}
