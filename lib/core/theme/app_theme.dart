import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const navy = Color(0xFF395678);
  static const navyDark = Color(0xFF354D69);
  static const teal = Color(0xFF72AEA6);
  static const background = Color(0xFFEEF2F5);
  static const doneGreen = Color(0xFFD9EDE4);
  static const doneCheck = Color(0xFF3E7C5B);
  static const priorityPink = Color(0xFFFDEFEE);
  static const accentRed = Color(0xFFB7575B);
  static const amber = Color(0xFFF0C569);
  static const ink = Color(0xFF2B3A4A);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: navy,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navy,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFF1B1F2A),
          foregroundColor: Colors.white,
        ),
      );
}
