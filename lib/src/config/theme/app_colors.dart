import 'package:flutter/cupertino.dart';

abstract class AppColors {
  // Light theme / dark theme is same, one diff is
  static const  darkBackgroundColor = Color.fromRGBO(39, 39, 39, 1);
  // In background color
  static const  primaryColor = Color(0xFFFF66BE);
  static const secondaryColor = Color(0xFFFFBBE2);
  static const tertiaryColor = Color(0xFFF5DF4D);

  // Background color
  static const backgroundPrimary = Color(0xFFffffff);
  static const backgroundSecondary = Color(0xFFF5F5F5);

  // Text color's
  static const textPrimary = Color(0xFF2C2C33);
  static const textSecondary = Color(0xFF7F7F7F);
  static const textInactive = Color(0xFFBFBFBF);
  static const textDisabled = Color(0xFFEDEBEA);
  // Text When bg is dark
  static const textInverse = Color(0xFFFFFFFF);
  static const textNegative = Color(0xFFDD4C1E);

  // Status colors
  static const statusSuccess = Color(0xFF78be2c);
  static const error = Color(0xFFE01E37);

  // Checkbox colors
  static const checkIsActive = Color(0xFF2C2C33);
  static const checkIsInactive = Color(0xFFBFBFBF);

  // Icon colors
  static const iconsPrimary = Color(0xFF2C2C33);
  static const iconsSecondary = Color(0xFFC7C7CC);
  static const iconsInverse = Color(0xFFFFFFFF);

  // Inputs background colors
  static const inputsBackground = Color(0xFFF5F5F5);

  // Stickers colors
  static const stickersBackground = Color(0xFFFFFFFF);
  // 0.3 opacity shall be
  static const stickersPlaceholder = Color(0xfFCECECE);

  // Divider colors
  static const dividerColor = Color(0xFFc7c7cc);

  // Decorative elements colors
  // 0.3 opacity shall be
  static const decorativeElementsColor = Color(0xFFCECECE);

  // Navigation bars?
  // 0.8 opacity shall be
  static const navigationBars = Color(0xFFFFFFFF);
}
