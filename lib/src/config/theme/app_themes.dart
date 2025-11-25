import 'package:flutter/material.dart';
import 'package:password_manager/src/config/theme/app_colors.dart';
import 'package:password_manager/src/config/theme/app_fonts.dart';

class AppThemes {
  final basicTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      surface: AppColors.inputsBackground,
    ),
    textTheme: TextTheme(
      bodyMedium: AppFonts.bodyMedium,
      labelLarge: AppFonts.labelLarge,
      headlineSmall: AppFonts.headlineSmall,
    ),
    buttonTheme: ButtonThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
    ),
  );

  final darkTheme = ThemeData.dark();
  final lightTheme = ThemeData.light();
}
