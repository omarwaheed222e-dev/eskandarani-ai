import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF0B2545);
  static const turquoise = Color(0xFF138A9E);
  static const sand = Color(0xFFF4F7F9);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: turquoise,
          primary: navy,
          secondary: turquoise,
          surface: sand,
        ),
        scaffoldBackgroundColor: sand,
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      );
}
