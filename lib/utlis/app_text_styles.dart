import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  // Private constructor
  const AppTextStyles._();
  // // Static const instances
  static const TextStyle heading1 = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    fontSize: 28,
  );
  static const TextStyle heading2 = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    fontSize: 22,
  );
  static const TextStyle regular = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.black,
    fontSize: 14,
  );
  static const TextStyle regularExtraLarge = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.darkGray,
    fontSize: 14,
  );
  static const TextStyle semibold = TextStyle(
    fontWeight: FontWeight.w600,
    color: AppColors.black,
    fontSize: 12,
  );
  static const TextStyle heading3 = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    fontSize: 20,
  );
  static const TextStyle large = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    fontSize: 17,
  );
  static const TextStyle small = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    fontSize: 12,
  );
  static const TextStyle bold = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.darkGray,
    fontSize: 12,
  );
  static const TextStyle smallExtra = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.gray,
    fontSize: 10,
  );
  static const TextStyle medium = TextStyle(
    fontWeight: FontWeight.w500,
    color: AppColors.black,
    fontSize: 17,
  );
  // Customizable text style factory (non-const)
  static TextStyle custom({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
}
