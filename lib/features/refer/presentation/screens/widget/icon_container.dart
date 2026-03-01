import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class IconContainer extends StatelessWidget {
  const IconContainer({
    required this.icon,
    super.key,
    this.iconBgColor = AppColors.whiteGrey,
    this.onTap,
    this.padding = 12,
    this.color = AppColors.whiteGrey,
    this.height = 35,
    this.width = 45,
  });
  final Widget icon;
  final Color iconBgColor;
  final VoidCallback? onTap;
  final double padding;
  final Color color;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 35,
      decoration: BoxDecoration(
        color: AppColors.whiteGrey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.gray.withAlpha(50)),
      ),
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Center(
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: icon,
          ),
        ),
      ),
    );
  }
}
