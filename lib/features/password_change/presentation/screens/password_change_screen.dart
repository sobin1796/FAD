import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_label_text.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/app_text_form_field.dart';
import 'package:FAD/features/common/custom_app_bar.dart';
import 'package:FAD/features/password_change/presentation/controllers/password_change_controller.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';

class PasswordChangeScreenParam {
  PasswordChangeScreenParam({
    required this.email,
    required this.otp,
  });

  final String email;
  final String otp;
}

class PasswordChangeScreen extends GetView<PasswordChangeController> {
  const PasswordChangeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as PasswordChangeScreenParam;
    return AppScaffold(
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VerticalSpacing(16),
                const Text(
                  'Reset Password',
                  style: AppTextStyles.heading1,
                ),
                const VerticalSpacing(8),
                const Text(
                  'Set a new password for your account.',
                  style: TextStyle(fontSize: 14, color: AppColors.darkGray),
                ),
                const VerticalSpacing(8),
                const AppLabelText(title: 'New Password'),
                AppTextFormField(
                  validator:
                      ValidationBuilder().required().minLength(8).build(),
                  hintText: 'Enter new password',
                  controller: controller.passwordController,
                ),
                const VerticalSpacing(16),
                const AppLabelText(title: 'Confirm Password'),
                AppTextFormField(
                  validator:
                      ValidationBuilder().required().minLength(8).build(),
                  hintText: 'Enter confirm password',
                  controller: controller.confirmPasswordController,
                ),
                const VerticalSpacing(24),
                AppOutlinedButton.blue(
                  text: 'Send',
                  onPressed: () async {
                    if (!AppUtils.validateForm(controller.formKey)) return;
                    UiHelper.showloaderdialog(context);
                    final isSuccess = await controller.sendNewPssword(
                      email: args.email,
                      token: args.otp,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    if (isSuccess) {
                      Get.offNamedUntil(
                        AppRoutes.loginPage,
                        (route) => route.settings.name == AppRoutes.loginPage,
                      );
                    } else {
                      AppUtils.showErrorSnackbar(
                        message: 'Failed to change password. Please try again.',
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
