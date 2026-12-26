import 'package:material_ui/material_ui.dart';

import 'package:flutter/services.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/app_strings.dart';

TextStyle _body(double size, FontWeight weight) => TextStyle(
  fontFamily: AppStrings.fontFamily,
  fontFamilyFallback: const ['sans-serif'],
  color: AppColors.secondary,
  fontSize: size,
  fontWeight: weight,
);

ThemeData appTheme() {
  return ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.background,
    ),
    primaryColor: AppColors.primary,
    hintColor: AppColors.hint,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: AppStrings.fontFamily,
    dividerTheme: const DividerThemeData(color: AppColors.lightGrey),
    inputDecorationTheme: const InputDecorationTheme(
      isDense: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
    ),
    textTheme: TextTheme(
      // Big headings, e.g. "WHAT ARE YOU CRAVING?"
      headlineLarge:   TextStyle(
        fontFamily: AppStrings.headingFontFamily,
        color: AppColors.secondary,
        fontSize: 32,
        fontWeight: FontWeight.w800,
      ),
      bodyLarge: _body(16, FontWeight.w400),
      bodyMedium: _body(14, FontWeight.w400),
      titleLarge: _body(20, FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      foregroundColor: AppColors.black,
      centerTitle: true,
      iconTheme: const IconThemeData(color: AppColors.black),
      backgroundColor: AppColors.background,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: _body(18, FontWeight.w600),
    ),
  );
}