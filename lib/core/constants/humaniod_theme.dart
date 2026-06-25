import 'package:flutter/material.dart';
import 'humanoid_colors.dart';
import 'humanoid_text_styles.dart';

class HumanoidTheme {
  const HumanoidTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: HumanoidTextStyles.fontFamily,
      scaffoldBackgroundColor: HumanoidColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: HumanoidColors.skyBlue,
        primary: HumanoidColors.skyBlue,
        secondary: HumanoidColors.teal,
        surface: HumanoidColors.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
