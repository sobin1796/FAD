import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_circular_container.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/home/presentation/screens/widget/details_container.dart';
import 'package:FAD/features/wallet/presentation/screens/wallet_balance_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AnalyticsContainer extends GetView<HomeController> {
  const AnalyticsContainer({super.key});

  static const _iconColor = Color.fromARGB(255, 86, 79, 218);

  Widget _buildAnalyticsTile({
    required IconData icon,
    required String title,
    required String subTitle,
    double? width,
  }) {
    return DetailsContainer(
      width: width,
      image: AppCircularContainer(
        backgroundColor: AppColors.gray.withAlpha(50),
        borderColor: AppColors.gray,
        child: Icon(icon, color: _iconColor, size: 20),
      ),
      title: title,
      subTitle: subTitle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 4.h,
            crossAxisSpacing: 1.w,
            childAspectRatio: 3.2 / 2,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildAnalyticsTile(
              icon: Icons.payments,
              title: 'Current \nBalance',
              subTitle:
                  controller.currentBalance.value.toString().toFixedString(1),
            ),
            _buildAnalyticsTile(
              icon: Icons.trending_up,
              title: 'Total \nEarned',
              subTitle:
                  ' ${controller.totalEarnings.value.toString().toFixedString(1)}',
            ),
            _buildAnalyticsTile(
              icon: Icons.visibility,
              title: 'Referrals \nEarned',
              subTitle:
                  controller.referalEarn.value.toString().toFixedString(1),
            ),
          ],
        );
      },
    );
  }
}
