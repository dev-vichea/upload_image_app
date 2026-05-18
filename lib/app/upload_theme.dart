import 'package:flutter/material.dart';

class UploadTheme {
  const UploadTheme._();

  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Colors.white;
  static const Color surfaceHigh = Color(0xFFF2F4F7);
  static const Color border = Color(0xFFD9DEE7);
  static const Color muted = Color(0xFF667085);
  static const Color text = Color(0xFF111827);
  static const Color primary = Color(0xFF0B6BFF);
  static const Color primarySoft = Color(0xFFA9CCFF);
  static const Color success = Color(0xFF22A65A);
  static const Color accent = Color(0xFFEA8A2A);

  static ThemeData get light {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        surface: surface,
      ),
      fontFamily: 'Arial',
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: text,
          fontSize: 30,
          fontWeight: FontWeight.w800,
          letterSpacing: 0,
        ),
        bodyMedium: TextStyle(color: text, fontSize: 16, letterSpacing: 0),
      ),
    );
  }
}
