import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppLabelText extends StatelessWidget {
  const AppLabelText({required this.title, super.key});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
