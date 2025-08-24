import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'app_spacing.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.buttonNormal,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.foregroundPrimary,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 28 / 22,
          color: AppColors.foregroundPrimary,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.title1Emphasized,
        displayMedium: AppTextStyles.title2Emphasized,
        displaySmall: AppTextStyles.title3Emphasized,
        bodyLarge: AppTextStyles.bodyRegular,
        bodyMedium: AppTextStyles.bodyMedium,
        bodySmall: AppTextStyles.bodyEmphasized,
        labelLarge: AppTextStyles.calloutRegular,
        labelMedium: AppTextStyles.footnoteRegular,
        labelSmall: AppTextStyles.captionRegular,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonNormal,
          foregroundColor: Colors.white,
          textStyle: AppTextStyles.bodyMedium,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPaddingHorizontal,
            vertical: AppSpacing.buttonPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.containerCornerRadius),
          ),
          minimumSize: const Size(AppSpacing.buttonSize, AppSpacing.buttonSize),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.buttonNormal,
        foregroundColor: Colors.white,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.buttonNormal,
        brightness: Brightness.light,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.buttonNormal,
      scaffoldBackgroundColor: AppColors.backgroundPrimary,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.backgroundPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 28 / 22,
          color: Colors.white,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 34 / 28,
          color: Colors.white,
        ),
        displayMedium: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 28 / 22,
          color: Colors.white,
        ),
        displaySmall: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 25 / 20,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 17,
          fontWeight: FontWeight.w400,
          height: 22 / 17,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 24 / 16,
          color: Colors.white,
        ),
        bodySmall: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 17,
          fontWeight: FontWeight.w600,
          height: 22 / 17,
          color: Colors.white,
        ),
        labelLarge: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 21 / 16,
          color: Colors.white,
        ),
        labelMedium: TextStyle(
          fontFamily: 'SF Pro',
          fontSize: 13,
          fontWeight: FontWeight.w400,
          height: 18 / 13,
          color: Colors.white,
        ),
        labelSmall: TextStyle(
          fontFamily: 'Inter',
          fontSize: 13,
          fontWeight: FontWeight.w400,
          height: 20 / 13,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonNormal,
          foregroundColor: Colors.white,
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 24 / 16,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.buttonPaddingHorizontal,
            vertical: AppSpacing.buttonPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.containerCornerRadius),
          ),
          minimumSize: const Size(AppSpacing.buttonSize, AppSpacing.buttonSize),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.buttonNormal,
        foregroundColor: Colors.white,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.buttonNormal,
        brightness: Brightness.dark,
      ),
    );
  }
}