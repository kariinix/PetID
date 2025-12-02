import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.orangePrimary,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.orangePrimary,
        secondary: AppColors.accentPeach,
        surface: AppColors.background,
        onPrimary: AppColors.textLight,
        onSurface: AppColors.textDark,
      ),

      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.brownDark,
        foregroundColor: AppColors.textLight,
        centerTitle: true,
      ),

      textTheme: base.textTheme.copyWith(
        bodyMedium: AppTextStyles.tileText16,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orangePrimary,
          foregroundColor: AppColors.textLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35),
          ),
          textStyle: AppTextStyles.button20,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          )
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.orangePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(35),
        ),
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
    );
  }
}

