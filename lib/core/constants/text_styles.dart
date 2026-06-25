import 'package:flutter/material.dart';
import 'humanoid_colors.dart';

class HumanoidTextStyles {
  const HumanoidTextStyles._();

  static const String fontFamily = 'Roboto';

  static const TextStyle _base = TextStyle(
    fontFamily: fontFamily,
    color: HumanoidColors.fontPrimary,
  );

  static TextStyle greetingRegular = _base.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w400,
  );

  static TextStyle greetingBold = _base.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static TextStyle subtitle = _base.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: HumanoidColors.textSecondary,
  );

  static TextStyle statNumber = _base.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static TextStyle statLabelInline = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: HumanoidColors.textSecondary,
  );

  static TextStyle statCaption = _base.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  static TextStyle badgeText = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.white,
    height: 1.3,
  );

  static TextStyle badgeNumberBold = _base.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle ctaButton = _base.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle dateLabel = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: HumanoidColors.textSecondary,
  );

  static TextStyle sectionHeading = _base.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static TextStyle pillButton = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: HumanoidColors.fontPrimary,
  );

  static TextStyle weekdayLabel = _base.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: HumanoidColors.textSecondary,
    letterSpacing: 0.5,
  );

  static TextStyle dayNumber = _base.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static TextStyle dayNumberSelected = _base.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: HumanoidColors.teal,
  );

  static TextStyle feedTitle = _base.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: HumanoidColors.textSecondary,
  );

  static TextStyle feedBody = _base.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: HumanoidColors.fontPrimary,
  );

  static TextStyle feedTimestamp = _base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: HumanoidColors.orange,
  );

  static TextStyle navLabel = _base.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );
}
