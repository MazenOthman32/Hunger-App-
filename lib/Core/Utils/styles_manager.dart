import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppFont { inter, poppins, roboto, LuckiestGuy }

class StylesManager {
  StylesManager._();

  static String _getFontFamily(AppFont font) {
    switch (font) {
      case AppFont.inter:
        return 'Inter';
      case AppFont.poppins:
        return 'Poppins';
      case AppFont.roboto:
        return 'Roboto';
      case AppFont.LuckiestGuy:
        return 'LuckiestGuy';
    }
  }

  static const AppFont defaultFont = AppFont.poppins;

  // ------------------------------
  // Headings
  // ------------------------------
  static TextStyle h1({AppFont font = defaultFont}) => TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    fontFamily: _getFontFamily(font),
  );

  static TextStyle h2({AppFont font = defaultFont}) => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _getFontFamily(font),
  );

  static TextStyle h3({AppFont font = defaultFont}) => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _getFontFamily(font),
  );

  // ------------------------------
  // Body Text
  // ------------------------------
  static TextStyle bodyLarge({AppFont font = defaultFont}) => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _getFontFamily(font),
  );

  static TextStyle bodyMedium({AppFont font = defaultFont}) => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _getFontFamily(font),
  );

  static TextStyle bodySmall({AppFont font = defaultFont}) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _getFontFamily(font),
  );

  // ------------------------------
  // Buttons
  // ------------------------------
  static TextStyle button({AppFont font = defaultFont}) => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _getFontFamily(font),
  );

  // ------------------------------
  // Caption / Hint
  // ------------------------------
  static TextStyle caption({AppFont font = defaultFont}) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _getFontFamily(font),
  );
}
