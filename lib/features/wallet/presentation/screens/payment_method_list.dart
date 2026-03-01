import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/enum/the_states.dart';
import 'package:FAD/features/common/app_container.dart';
import 'package:FAD/features/common/app_loading_widget.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentMethodList extends GetView<HomeController> {
  const PaymentMethodList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.paymentState.value.whenOrElse(
          loading: () => const AppLoadingWidget.small(),
          orElse: () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const VerticalSpacing(8),
              ReferralTile(
                title: 'E-sewa',
                onTap: () async {
                  final isSuccess = await controller.payAmount(
                      amount: controller.totalEarnings.value, method: 'esewa');
                  if (isSuccess) {
                    Navigator.pop(context);
                  }
                },
                icon: Assets.images.esewaIcon.image(),
              ),
              const VerticalSpacing(4),
              ReferralTile(
                title: 'Khalti',
                onTap: () async {
                  final isSuccess = await controller.payAmount(
                      amount: controller.totalEarnings.value, method: 'khalti');
                  if (isSuccess) {
                    Navigator.pop(context);
                  }
                },
                icon: Assets.images.khalti.image(),
              ),
            ],
          ),
        ));
  }
}

class ReferralTile extends StatelessWidget {
  const ReferralTile({
    required this.title,
    required this.icon,
    super.key,
    this.iconBgColor = AppColors.primaryBlue,
    this.onTap,
  });
  final String title;
  final Widget icon;
  final Color iconBgColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: AppContainer(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: ListTile(
            onTap: onTap,
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: iconBgColor,
              child: icon,
            ),
            title: Text(
              title,
              style: AppTextStyles.heading3,
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.darkGray,
            ),
          ),
        ),
      ),
    );
  }
}
