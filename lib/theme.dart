import 'package:flutter/material.dart';

ThemeData buildTheme() {
  // Primary color Teal #00897B: app bars, main buttons, doctor avatars
  // Background Light grey #F5F5F5
  const teal = Color(0xFF00897B);

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: teal,
      primary: teal,
      primaryContainer: teal, // CircleAvatar background (doctor avatars)
      onPrimaryContainer: Colors.white, // icon or letter inside the avatar
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),

    // all AppBars
    appBarTheme: const AppBarTheme(
      backgroundColor: teal,
      foregroundColor: Colors.white, // title and icons
      centerTitle: false, // title on the left
    ),

    // Cards White, 8dp rounded corners, 8dp space between cards, 16dp page padding
    cardTheme: CardThemeData(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      // 4 below one card + 4 above the next = 8 between cards
      margin: const EdgeInsets.symmetric(vertical: 4),
    ),

    // Name text 16sp, bold
    // Secondary text 14sp, grey #757575
    textTheme: const TextTheme(
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFF757575),
      ),
    ),

    // Buttons Full width, 48dp high, 8dp rounded corners
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    listTileTheme: const ListTileThemeData(
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      subtitleTextStyle: TextStyle(fontSize: 14, color: Color(0xFF757575)),
    ),


    // Error text Red, under the field or the buttons
    inputDecorationTheme: const InputDecorationTheme(
      errorStyle: TextStyle(color: Colors.red),
    ),
  );
}
