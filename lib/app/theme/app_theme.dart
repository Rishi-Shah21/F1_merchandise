import 'package:flutter/material.dart';

class AppTheme {
  static const darkBackground = Color(0xFF0E0E0E);

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: darkBackground,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
  );
}
