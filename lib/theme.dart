import 'package:flutter/material.dart';

class AppTheme {
  static const green = Color(0xFF0B4D3A);
  static const greenLight = Color(0xFFE6F2ED);
  static const gold = Color(0xFFC9A227);
  static const bg = Color(0xFFF8F9F8);
  static const white = Colors.white;

  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: bg,
    primaryColor: green,
    useMaterial3: true,
    fontFamily: 'Poppins',
    appBarTheme: AppBarTheme(
      backgroundColor: white,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}
