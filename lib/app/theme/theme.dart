import 'package:flutter/material.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,

  colorScheme: ColorScheme.light(
    surface: AppColors.backgroundColor,
    onSurface: AppColors.whiteColor,
    onPrimary: AppColors.slate900,
    onSecondary: AppColors.darkOnBackgroundColor,
    onPrimaryContainer: AppColors.whiteColor,
  )
);


ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,

  colorScheme: ColorScheme.dark(
    surface: AppColors.darkBackgroundColor,
    onSurface: AppColors.darkOnBackgroundColor,
    onPrimary: AppColors.grey100,
    onSecondary: AppColors.grey200,
    onPrimaryContainer: AppColors.slate900.withOpacity(0.4),
  )
);