import 'package:evently/utlis/app_color.dart';
import 'package:evently/utlis/app_text_style.dart';
import 'package:flutter/material.dart';

class AppThem {

  static ThemeData lightThem = ThemeData(
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.lightPrimary,
        onPrimary: AppColors.lightOnPrimary,
        secondary: AppColors.lightSecondary,
        onSecondary: AppColors.lightOnSecondary,
        error: AppColors.lightError,
        onError: AppColors.lightOnError,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightOnSurface,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyle.headline!.copyWith(
          color: AppColors.lightOnPrimary,
        ),
      )
  );
  static ThemeData darkThem = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
    ),
    textTheme: TextTheme(
      displayLarge: AppTextStyle.headline!.copyWith(
        color: AppColors.darkOnPrimary,
      ),
    ),
    inputDecorationTheme:  InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,

      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(
          color: Color(0xffE6E6E6),
          width: 1,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(
          color: Color(0xffE6E6E6),
          width: 1,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(
          color: AppColors.darkPrimary, // أو اللون الأزرق اللي عندك
          width: 2,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(
          color: Colors.red,
          width: 1,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(
          color: Colors.red,
          width: 2,
        ),
      ),

      hintStyle: TextStyle(
        color: Color(0xff9E9E9E),
        fontSize: 16,
      ),
    ),
  );
}