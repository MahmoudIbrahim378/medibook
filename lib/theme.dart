import 'package:flutter/material.dart';

const teal = Color(0xff00897b);
const titleStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
const detailStyle = TextStyle(fontSize: 14, color: Color(0xff757575));
ThemeData buildTheme() {
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: teal)
        .copyWith(primary: teal, error: Colors.red),
    scaffoldBackgroundColor: const Color(0xfff5f5f5),
    appBarTheme: const AppBarTheme(
      backgroundColor: teal,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      shape: shape,
      margin: const EdgeInsets.only(bottom: 8),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      filled: true,
      fillColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        shape: shape,
      ),
    ),
  );
}
