import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppContainer extends StatelessWidget {
  const AppContainer({
    super.key,
    this.borderColor,
    this.child,
    this.padding = 8,
    this.backgroundColor = AppColors.white,
    this.boxShadow,
    this.radius = 16,
    this.width,
  });
  final Color? borderColor;
  final Widget? child;
  final double padding;
  final double radius;
  final double? width;

  final Color backgroundColor;
  final List<BoxShadow>? boxShadow;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        boxShadow: boxShadow,
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? AppColors.gray.withAlpha(50)),
      ),
      child: child,
    );
  }
}
