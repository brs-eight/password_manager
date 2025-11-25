import 'package:flutter/cupertino.dart';
import 'package:password_manager/src/constants/constants.dart';

/// Contains all the configuration for fonts
/// Textstyles especcialy
abstract class AppFonts {
  // TTtravels font is used mostly
  // Basic font for all the Text wgets
  static const bodyMedium = TextStyle(
    fontFamily: primaryFont,
    fontStyle: FontStyle.normal,
    fontSize: 24,
  );

  // TextBitton
  static const labelLarge = TextStyle(
    fontFamily: primaryFont,
    fontStyle: FontStyle.italic,
    fontSize: 15,
    letterSpacing: 0,
  );

  static const displayMedium = TextStyle(
    fontFamily: primaryFont,
    fontStyle: FontStyle.normal,
    fontSize: 18,
    letterSpacing: 0,
  );
  static const displaySmall = TextStyle(
    fontFamily: primaryFont,
    fontStyle: FontStyle.normal,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  // Forgot
  static const headlineSmall = TextStyle(
    fontFamily: primaryFont,
    fontStyle: FontStyle.normal,
    fontSize: 12,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
  );
}
