import 'package:flutter/material.dart';
import '../constants/app_dimens.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static InputDecorationTheme _buildInputTheme(
      Color fillColor, Color borderColor) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimens.p16, vertical: AppDimens.p16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        borderSide: const BorderSide(
            color: AppColors.primary, width: AppDimens.strokeWidth),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color color) {
    return TextTheme(
      headlineLarge: TextStyle(
          fontSize: AppDimens.fontHeader,
          fontWeight: FontWeight.bold,
          color: color),
      titleLarge: TextStyle(
          fontSize: AppDimens.fontXLarge,
          fontWeight: FontWeight.bold,
          color: color),
      bodyLarge: TextStyle(fontSize: AppDimens.fontLarge, color: color),
      bodyMedium: TextStyle(fontSize: AppDimens.fontBody, color: color),
      bodySmall: TextStyle(fontSize: AppDimens.fontSmall, color: color),
    );
  }

  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.scaffoldLight,
    primaryColor: AppColors.primary,
    textTheme: _buildTextTheme(Colors.black87),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.cardLight,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        side: const BorderSide(color: AppColors.borderLight),
      ),
      margin: const EdgeInsets.symmetric(
          vertical: AppDimens.p6, horizontal: AppDimens.p16),
    ),
    inputDecorationTheme:
        _buildInputTheme(AppColors.inputLight, AppColors.borderLight),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      shape: CircleBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.white,
      indicatorColor: AppColors.primary.withOpacity(0.15),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
            fontSize: AppDimens.fontSmall, fontWeight: FontWeight.w600),
      ),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.scaffoldDark,
    primaryColor: AppColors.primary,
    textTheme: _buildTextTheme(Colors.white),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.cardDark,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cardDark,
      foregroundColor: AppColors.white,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.r12),
        side: const BorderSide(color: AppColors.borderDark),
      ),
      margin: const EdgeInsets.symmetric(
          vertical: AppDimens.p6, horizontal: AppDimens.p16),
    ),
    inputDecorationTheme:
        _buildInputTheme(AppColors.inputDark, AppColors.borderDark),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      shape: CircleBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.cardDark,
      indicatorColor: AppColors.primary.withOpacity(0.3),
      iconTheme:
          WidgetStateProperty.all(const IconThemeData(color: Colors.white70)),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
            fontSize: AppDimens.fontSmall,
            fontWeight: FontWeight.w600,
            color: Colors.white70),
      ),
    ),
  );
}
