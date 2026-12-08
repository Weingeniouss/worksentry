// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'app_color.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColor.background,
    cardColor: AppColor.cardBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primaryButton,
      brightness: Brightness.light,
      surface: AppColor.background,
    ),
    useMaterial3: true,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColor.darkBackground,
    cardColor: AppColor.darkCardBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primaryButton,
      brightness: Brightness.dark,
      surface: AppColor.darkBackground,
    ),
    useMaterial3: true,
  );
}
