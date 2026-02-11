import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

InputDecoration CustomTextInputDecoration(hint, themeController){
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: themeController.isDark.value
        ? AppColors.emerald100.withOpacity(0.1)
        : AppColors.grey50,
    hintStyle: GoogleFonts.inter(
        fontSize: 12,
        color: AppColors.grey500
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.emerald500, width: 2),
    ),
    hoverColor: AppColors.grey100,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: themeController.isDark.value
          ? AppColors.grey700
          : AppColors.grey200),
    ),
  );
}