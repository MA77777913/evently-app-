import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.white,

    primaryColor: AppColors.black,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.black,
    ),

    colorScheme: const ColorScheme.light(
      primary: AppColors.black,
      secondary: AppColors.gray,
      surface: AppColors.white,
    ),
    //
    // textTheme: const TextTheme(
    //   bodyLarge: TextStyle(
    //     color: AppColors.black,
    //   ),
    //   bodyMedium: TextStyle(
    //     color: AppColors.black,
    //   ),
    // ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor: AppColors.black,

    primaryColor: AppColors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black,
      foregroundColor: AppColors.white,
    ),

    colorScheme: const ColorScheme.dark(
      primary: AppColors.white,
      secondary: AppColors.gray,
      surface: AppColors.black,
    ),

    // textTheme: const TextTheme(
    //   bodyLarge: TextStyle(
    //     color: AppColors.white,
    //   ),
    //   bodyMedium: TextStyle(
    //     color: AppColors.white,
    //   ),
    // ),
  );
}