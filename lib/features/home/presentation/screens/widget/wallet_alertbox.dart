import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/preferences/preferences.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_container.dart';
import 'package:FAD/features/common/app_inkwell.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/wallet/presentation/screens/payment_method_list.dart';
import 'package:FAD/features/wallet/presentation/screens/wallet_balance_details.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class WalletAlertbox extends StatelessWidget {
  const WalletAlertbox({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          width: screenWidth, // take full width
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Your Wallet',
                      style: AppTextStyles.large
                          .copyWith(fontWeight: FontWeight.w800, fontSize: 20),
                    ),
                    const Spacer(),
                    AppInkwell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 25,
                        color: AppColors.darkGray,
                      ),
                    ),
                  ],
                ),
                const VerticalSpacing(12),
                const WalletBalanceDetails(),
                const VerticalSpacing(12),
                const PaymentMethodList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LogOutAlert extends GetView<HomeController> {
  const LogOutAlert({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final provide = Get.find<Preferences>();
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          width: screenWidth, // take full width
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      'Logout Account ?',
                      style: AppTextStyles.large
                          .copyWith(fontWeight: FontWeight.w800, fontSize: 20),
                    ),
                    const Spacer(),
                    AppInkwell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 25,
                        color: AppColors.darkGray,
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Align(
                    child: Text(
                      'Are you sure you want to logout? ',
                      style: AppTextStyles.regular,
                    ),
                  ),
                ),
                const VerticalSpacing(8),
                Row(
                  children: [
                    Expanded(
                      child: Button(
                        text: 'Cancel',
                        isCancel: true,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const HorizontalSpacing(8),
                    Expanded(
                      child: Button(
                        text: 'Logout',
                        isCancel: false,
                        onTap: () async {
                          UiHelper.showloaderdialog(context);
                          provide.saveLOGOUT();
                          await Future.delayed(const Duration(seconds: 1));
                          Navigator.pop(Get.overlayContext!);
                          Get.toNamed(AppRoutes.loginPage);
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  const Button({
    required this.isCancel,
    required this.text,
    required this.onTap,
    super.key,
  });
  final VoidCallback onTap;
  final String text;
  final bool isCancel;
  @override
  Widget build(BuildContext context) {
    return AppInkwell(
      onTap: onTap,
      child: AppContainer(
        radius: 8,
        backgroundColor:
            isCancel ? AppColors.red.withAlpha(90) : AppColors.blueDimLight,
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: isCancel ? AppColors.red : AppColors.black),
          ),
        ),
      ),
    );
  }
}
