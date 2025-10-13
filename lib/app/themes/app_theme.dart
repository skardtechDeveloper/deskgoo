import 'package:flutter/material.dart';

class AppTheme {
  static const Color myPrimaryColor = Color(0xFFed171e);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.grey.shade50,

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: myPrimaryColor,
      onPrimary: Colors.white,
      secondary: Colors.deepPurple,
      onSecondary: Colors.white,
      error: Colors.redAccent,
      onError: Colors.white,
      background: Color(0xFFF7F7F7),
      onBackground: Colors.black87,
      surface: Colors.white,
      onSurface: Colors.black87,
    ),

    // Use CardThemeData on newer Flutter SDKs (Material 3)
    cardTheme: const CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent, // prevents the auto tint
      elevation: 2,
      margin: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),

    textTheme: Typography.blackCupertino,
    iconTheme: const IconThemeData(color: Colors.black),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: myPrimaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: myPrimaryColor,
      foregroundColor: Colors.white,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: myPrimaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),

    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: myPrimaryColor,
      onPrimary: Colors.black,
      secondary: Colors.deepPurpleAccent,
      onSecondary: Colors.white,
      error: Colors.redAccent,
      onError: Colors.black,
      background: Color(0xFF121212),
      onBackground: Colors.white70,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white70,
    ),

    cardTheme: const CardThemeData(
      color: Color(0xFF1E1E1E),
      surfaceTintColor: Colors.transparent, // disables auto tinting
      elevation: 2,
      margin: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),

    textTheme: Typography.whiteCupertino,
    iconTheme: const IconThemeData(color: Colors.white),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: myPrimaryColor,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: myPrimaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
