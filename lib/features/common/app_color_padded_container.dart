import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppColorPaddedContainer extends StatelessWidget {
  const AppColorPaddedContainer({
    required this.child,
    super.key,
    this.color = AppColors.white,
    this.onTap,
    this.width,
    this.borderColor = AppColors.gray,
    this.borderRadius = 12.0,
    this.horizontalPadding = 20,
    this.verticalPadding,
    this.margin,
    this.height,
    this.boxShadow,
  });
  final Color color;
  final void Function()? onTap;
  final double? width;
  final double? height;

  final Color borderColor;
  final double borderRadius;
  final double horizontalPadding;
  final double? margin;
  final List<BoxShadow>? boxShadow;

  final double? verticalPadding;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(margin ?? 0),
        width: width,
        height: height,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding ?? 0,
        ),
        decoration: BoxDecoration(
          boxShadow: boxShadow,
          border: Border.all(color: borderColor),
          color: color,
          borderRadius: BorderRadius.circular(
            borderRadius,
          ),
        ),
        child: child,
      ),
    );
  }
}
