import 'package:flutter/material.dart';

class AppColors {
  static const green = Color(0xFF1F6F54);
  static const greenSoft = Color(0xFFDDEFE5);
  static const cream = Color(0xFFFAF6EF);
  static const ink = Color(0xFF1D2A24);
  static const muted = Color(0xFF5B6A62);
  static const line = Color(0xFFE0D6C4);
  static const sand = Color(0xFFEFE7D8);
  static const honey = Color(0xFFF2B84B);
  static const danger = Color(0xFFA63F18);
  static const sidebar = Color(0xFF16382C);
}

class AppTheme {
  static OutlineInputBorder _border(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c),
      );

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.green,
          primary: AppColors.green,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.cream,
          foregroundColor: AppColors.ink,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: _border(AppColors.line),
          enabledBorder: _border(AppColors.line),
          focusedBorder: _border(AppColors.green),
        ),
      );
}
