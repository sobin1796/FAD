import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_loading_widget.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    required this.text,
    super.key,
    this.onPressed,
    this.textColor = AppColors.white,
    this.backgroundColor = AppColors.white,
    this.height = 53,
    this.width = double.infinity,
    this.isLoading = false,
    this.borderColor = AppColors.orange,
    this.borderRadius = 24,
    this.hasShadow = true,
    this.safePadding = false,
    this.leading,
  });

  const AppOutlinedButton.blue({
    required this.text,
    super.key,
    this.onPressed,
    this.textColor = AppColors.white,
    this.backgroundColor = AppColors.primaryBlue,
    this.height = 52,
    this.width = double.infinity,
    this.isLoading = false,
    this.borderColor = Colors.transparent,
    this.borderRadius = 12,
    this.hasShadow = true,
    this.safePadding = false,
    this.leading,
  });

  const AppOutlinedButton.Outlined({
    required this.text,
    super.key,
    this.onPressed,
    this.textColor = AppColors.red,
    this.backgroundColor = AppColors.white,
    this.height = 52,
    this.width = double.infinity,
    this.isLoading = false,
    this.borderColor = AppColors.red,
    this.borderRadius = 12,
    this.hasShadow = true,
    this.safePadding = false,
    this.leading,
  });

  final String text;
  final void Function()? onPressed;
  final Color textColor;
  final Color backgroundColor;
  final double? height;
  final double? width;
  final bool isLoading;
  final double borderRadius;
  final Color? borderColor;
  final bool hasShadow;
  final bool safePadding;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    return Padding(
      padding: safePadding ? EdgeInsets.only(bottom: 20.h) : EdgeInsets.zero,
      child: GestureDetector(
        onTap: () {
          if (isEnabled) {
            HapticFeedback.lightImpact();
            AppUtils.unfocusKeyboard(context);
            onPressed?.call();
          }
        },
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor ?? AppColors.orange,
            ),
          ),
          child: Center(
            child: isLoading
                ? const AppLoadingWidget.small(
                    color: AppColors.white,
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leading != null) leading!,
                      Text(
                        text,
                        style: TextStyle(
                          fontSize: 16,
                          color: textColor ?? AppColors.black,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
