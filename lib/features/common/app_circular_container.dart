import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppCircularContainer extends StatelessWidget {
  const AppCircularContainer({
    required this.child,
    super.key,
    this.borderColor,
    this.backgroundColor = AppColors.white,
  });
  final Widget child;
  final Color? borderColor;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor ?? AppColors.primaryBlue,
        ),
      ),
      child: child,
    );
  }
}
