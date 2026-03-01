import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppDivider extends StatelessWidget {
  const AppDivider(
      {this.height,
      this.indent = 1,
      this.endent = 1,
      super.key,
      this.color = AppColors.primaryBlue,
      this.thickness,});
  final Color color;
  final double indent;
  final double endent;
  final double? height;
  final double? thickness;

  @override
  Widget build(BuildContext context) {
    return Divider(
      endIndent: endent,
      indent: indent,
      color: color,
      height: height ?? 1,
      thickness: thickness ?? 1,
    );
  }
}

class GreyDivider extends StatelessWidget {
  const GreyDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: AppColors.primaryBlue,
      height: 1,
    );
  }
}
