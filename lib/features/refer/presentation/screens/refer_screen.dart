import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/enum/the_states.dart';
import 'package:FAD/features/common/app_error_widget.dart';
import 'package:FAD/features/common/app_loading_widget.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/custom_app_bar.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/home/presentation/screens/widget/refer_list_tile.dart';
import 'package:FAD/utlis/app_text_styles.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReferScreen extends GetView<HomeController> {
  const ReferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const CustomAppBar(
        title: 'Refer & Earn',
      ),
      body: controller.referState.value.whenOrElse(
        loading: () => const AppLoadingWidget.small(),
        error: () => AppErrorWidget(
          onTap: () async {
            await controller.getReferral();
          },
        ),
        orElse: () {
          return controller.referralResponse.isEmpty
              ? Center(
                  child: Text(
                    'No referral yet',
                    style: AppTextStyles.large
                        .copyWith(color: AppColors.primaryBlue),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    height: 250,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final v = controller.referralResponse[index];
                        return ReferralTile(
                            email: v?.newUser?.name,
                            referralAmount: v?.earnedAmount);
                      },
                      itemCount: controller.referralResponse.length,
                    ),
                  ),
                );
        },
      ),
    );
  }
}
