import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/enum/the_states.dart';
import 'package:FAD/features/common/app_bottom_spacing.dart';
import 'package:FAD/features/common/app_container.dart';
import 'package:FAD/features/common/app_error_widget.dart';
import 'package:FAD/features/common/app_loading_widget.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/home/presentation/screens/widget/ad_watch_container.dart';
import 'package:FAD/features/home/presentation/screens/widget/analytics_container.dart';
import 'package:FAD/features/home/presentation/screens/widget/share_alertbox.dart';
import 'package:FAD/features/home/presentation/screens/widget/share_platform.dart';
import 'package:FAD/features/home/presentation/screens/widget/wallet_alertbox.dart';
import 'package:FAD/features/refer/presentation/screens/widget/icon_container.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return AppScaffold(
          appBar: AppBar(
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Assets.images.fadLogo.svg(height: 35),
            ),
            actions: [
              IconContainer(
                padding: 8,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => const ReferDialog(),
                  );
                },
                icon: const Icon(
                  Icons.share_outlined,
                  color: AppColors.primaryBlue,
                  size: 15,
                ),
              ),
              const HorizontalSpacing(12),
              IconContainer(
                padding: 8,
                onTap: () {
                  Get.toNamed(AppRoutes.referScreen);
                },
                icon: Assets.images.referIcon.image(
                  color: AppColors.primaryBlue,
                  height: 15,
                ),
              ),
              const HorizontalSpacing(12),
              IconContainer(
                padding: 8,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => const WalletAlertbox(),
                  );
                },
                icon: const Icon(
                  Icons.wallet,
                  color: AppColors.primaryBlue,
                  size: 20,
                ),
              ),
              const HorizontalSpacing(12),
              IconContainer(
                padding: 8,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => const LogOutAlert(),
                  );
                },
                icon: const Icon(
                  Icons.logout,
                  color: AppColors.red,
                  size: 15,
                ),
              ),
              const HorizontalSpacing(12),
              const SizedBox(width: 16),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                const VerticalSpacing(12),
                controller.state.value.whenOrElse(
                  error: () => Center(
                    child: AppErrorWidget(
                      onTap: () async {
                        await controller.fetchSettings();
                      },
                    ),
                  ),
                  loading: () => const Center(child: AppLoadingWidget.small()),
                  orElse: () => Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppContainer(
                              radius: 12,
                              child: Row(
                                children: [
                                  const HorizontalSpacing(10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Welcome, ${controller.userDetails.value?.name} 👋',
                                          style: AppTextStyles.semibold
                                              .copyWith(fontSize: 18),
                                        ),
                                        const VerticalSpacing(4),
                                        Text(
                                          controller.userDetails.value?.email ??
                                              '',
                                          style:
                                              AppTextStyles.semibold.copyWith(
                                            fontSize: 12,
                                            color: AppColors.darkGray,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  if (controller.profileUrl.value.isNotEmpty)
                                    CircleAvatar(
                                      radius: 25,
                                      backgroundImage: NetworkImage(
                                        controller.profileUrl.value,
                                      ),
                                    )
                                  else
                                    CircleAvatar(
                                      radius: 25,
                                      backgroundColor: AppColors.primaryBlue,
                                      child: Text(
                                        controller.profileName.value.isNotEmpty
                                            ? controller.profileName.value
                                                .substring(0, 1)
                                                .toUpperCase()
                                            : '',
                                        style: AppTextStyles.semibold.copyWith(
                                          fontSize: 20,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const VerticalSpacing(16),
                            const AnalyticsContainer(),
                            const VerticalSpacing(16),
                            const AdWatchContainer(),
                            const VerticalSpacing(16),
                            AppOutlinedButton.blue(
                              backgroundColor: controller.isScrollEnabled.value
                                  ? AppColors.primaryBlue
                                  : AppColors.gray.withAlpha(100),
                              text: 'Next',
                              onPressed: () async {
                                if (controller.isScrollEnabled.value &&
                                    controller.adsList.isNotEmpty) {
                                  await controller.deleteCurrentAd();
                                  controller.resetTimer();
                                  if (controller.selectedIndex.value == 1) {
                                    controller.pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                }
                              },
                            ),
                            const AppBottomSpacing(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
