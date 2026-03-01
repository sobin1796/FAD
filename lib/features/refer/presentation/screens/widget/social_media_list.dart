import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/home/presentation/screens/widget/share_platform.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MediaTile extends GetView<HomeController> {
  const MediaTile({
    required this.title,
    required this.icon,
    super.key,
    this.iconBgColor = AppColors.white,
    this.onTap,
  });
  final String title;
  final Widget icon;
  final Color iconBgColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final url =
        'https://earnfromfad.com/login?ref=${controller.userDetails.value?.id}';
    return Container(
      height: 45,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(25),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: InkWell(
        onTap: () async {
          await shareOnPlatform(url);
        },
        child: Row(
          children: [
            icon,
            const HorizontalSpacing(8),
            Text(
              title,
              style: AppTextStyles.large
                  .copyWith(color: AppColors.black, fontSize: 14),
            ),
            const HorizontalSpacing(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const HorizontalSpacing(2),
                const Icon(Icons.facebook, color: Colors.blue, size: 25),
                const HorizontalSpacing(8),
                Assets.images.instagram.image(height: 20),
                const HorizontalSpacing(4),
                Assets.images.wa.image(fit: BoxFit.cover, height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
