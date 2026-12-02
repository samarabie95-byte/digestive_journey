import 'package:flutter/material.dart';

class AppColors {
  static const ink = Color(0xFF16323A);
  static const teal = Color(0xFF0B6E6E);
  static const tealDark = Color(0xFF084C52);
  static const mint = Color(0xFFD7F0EA);
  static const coral = Color(0xFFE8685A);
  static const gold = Color(0xFFF4B942);
  static const cream = Color(0xFFFFF8EF);
  static const good = Color(0xFF2E9E6B);
  static const bad = Color(0xFFD64545);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.teal,
    primary: AppColors.teal,
    secondary: AppColors.coral,
  );
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.cream,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.ink,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.teal,
        side: const BorderSide(color: AppColors.teal, width: 1.6),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.teal,
      unselectedLabelColor: Colors.black54,
      indicatorColor: AppColors.teal,
      labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
      dividerColor: Colors.transparent,
    ),
  );
}
