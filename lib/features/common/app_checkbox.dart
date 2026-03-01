import 'package:FAD/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({required this.value, super.key, this.onChanged});
  final bool value;
  final void Function(bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.h,
      width: 24.w,
      child: Checkbox(
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            width: states.contains(
              WidgetState.selected,
            )
                ? 4
                : 2,
            color: states.contains(
              WidgetState.selected,
            )
                ? AppColors.primaryBlue
                : AppColors.white,
            strokeAlign: BorderSide.strokeAlignCenter,
          ),
        ),
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primaryBlue
              : AppColors.white,
        ),
        value: value,
        onChanged: onChanged,
        checkColor: Colors.white,
      ),
    );
  }
}
