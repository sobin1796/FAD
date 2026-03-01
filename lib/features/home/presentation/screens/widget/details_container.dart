import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_inkwell.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';

class DetailsContainer extends StatelessWidget {
  const DetailsContainer({
    required this.title,
    required this.subTitle,
    required this.image,
    this.width,
    super.key,
    this.borderColor,
  });
  final String title;
  final String subTitle;
  final Widget image;
  final Color? borderColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return AppInkwell(
      padding: 0,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        width: width ?? double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border:
              Border.all(color: borderColor ?? AppColors.gray.withAlpha(50)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.regularExtraLarge
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                  const VerticalSpacing(4),
                  Text(
                    subTitle,
                    style: AppTextStyles.large.copyWith(
                      color: AppColors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            image,
          ],
        ),
      ),
    );
  }
}
