import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_label_text.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/app_text_form_field.dart';
import 'package:FAD/features/common/custom_app_bar.dart';
import 'package:FAD/features/forgot_password/presentation/controllers/forgot_password_controller.dart';
import 'package:FAD/features/otp_verify/presentation/screens/otp_verify_screen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  'Forgot Password ?',
                  style: AppTextStyles.heading1,
                ),
                const VerticalSpacing(16),
                const Text(
                  'Please enter your email to receive a link to create a new password via email.',
                  style: TextStyle(fontSize: 14, color: AppColors.darkGray),
                ),
                const VerticalSpacing(16),
                const AppLabelText(title: 'Email'),
                AppTextFormField(
                  validator: ValidationBuilder().required().build(),
                  hintText: 'Enter your email',
                  controller: controller.emailController,
                ),
                const VerticalSpacing(24),
                SizedBox(
                  width: double.infinity,
                  child: AppOutlinedButton.blue(
                    text: 'Send',
                    onPressed: () async {
                      if (!AppUtils.validateForm(controller.formKey)) return;
                      UiHelper.showloaderdialog(context);
                      final isSuccess = await controller.sendEmail();
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      if (isSuccess) {
                        Get.toNamed(
                          AppRoutes.otpVerifyScreen,
                          arguments: OtpVerifyScreenParam(
                            email: controller.emailController.text,
                            isOtpForForgotPassword: true,
                          ),
                        );
                      }
                    },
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
