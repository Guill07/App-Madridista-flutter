import 'package:flutter/material.dart';

class AppTheme {
  static const Color azulOscuro = Color(0xFF051A38);
  static const Color blanco = Color(0xFFFCFCFC);
  static const Color dorado = Color(0xFFDEAE36);

  static ThemeData get temaMadridista {
    return ThemeData(
      scaffoldBackgroundColor: blanco,
      primaryColor: azulOscuro,
      colorScheme: const ColorScheme.light(
        primary: azulOscuro,
        secondary: dorado,
        surface: blanco,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: azulOscuro,
        foregroundColor: blanco,
        centerTitle: true,
      ),
    );
  }
}
