import 'package:flutter/material.dart';

class UaiAppTheme {
  static const Color bg = Color(0xFFEFE3D6);      
  static const Color olive = Color(0xFF9CB178);    
  static const Color text = Color(0xFF1F1F1F);

  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: bg,
      elevation: 0,
      centerTitle: false,
      foregroundColor: text,
      titleTextStyle: TextStyle(
        color: text,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: text, fontSize: 14, height: 1.35),
      bodyLarge: TextStyle(color: text, fontSize: 15, height: 1.35),
    ),
  );
}
