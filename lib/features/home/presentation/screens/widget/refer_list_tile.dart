import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_container.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReferralTile extends GetView<HomeController> {
  const ReferralTile({this.email, this.referralAmount, super.key});
  final String? email;
  final String? referralAmount;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: AppContainer(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
          ),
          child: ListTile(
            onTap: () {},
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Icon(
                Icons.card_giftcard,
                color: AppColors.primaryWhite,
              ),
            ),
            title: Text(
              'Referrals',
              style: AppTextStyles.medium,
            ),
            subtitle: Text(
              email ?? '',
              style: AppTextStyles.small
                  .copyWith(color: AppColors.gray, fontSize: 12),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  referralAmount ?? '',
                  style: AppTextStyles.medium,
                ),
                HorizontalSpacing(4),
                Text(
                  ' ADES',
                  style: AppTextStyles.medium.copyWith(
                    color: AppColors.primaryBlue,
                    fontSize: 12,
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
