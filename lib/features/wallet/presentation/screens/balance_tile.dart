import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_inkwell.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';

class BalanceTile extends StatelessWidget {
  const BalanceTile({
    required this.title,
    required this.subTitle,
    this.width,
    super.key,
    this.borderColor,
  });
  final String title;
  final String subTitle;
  final Color? borderColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return AppInkwell(
      padding: 0,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        width: width ?? double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 244, 242, 242),
          borderRadius: BorderRadius.circular(16),
          border:
              Border.all(color: borderColor ?? AppColors.gray.withAlpha(50)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  subTitle,
                  style: AppTextStyles.small.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
                Text(
                  ' ADES',
                  style: AppTextStyles.small.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Text(
              title,
              style: AppTextStyles.regularExtraLarge
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
