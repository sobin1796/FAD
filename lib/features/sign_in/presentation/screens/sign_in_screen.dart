import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/preferences/preferences.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_inkwell.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/app_text_form_field.dart';
import 'package:FAD/features/forgot_password/presentation/controllers/forgot_password_bindings.dart';
import 'package:FAD/features/otp_verify/presentation/screens/otp_verify_screen.dart';
import 'package:FAD/features/sign_in/presentation/controllers/sign_in_controller.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';

class SignInScreen extends GetView<SignInController> {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AppScaffold(
        body: Stack(
          children: [
            Positioned(
              top: -100,
              left: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF133E87), AppColors.primaryBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const VerticalSpacing(10),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            text: 'Welcome Back, ',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Lexend',
                            ),
                            children: [
                              TextSpan(
                                text: 'Login',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Lexend',
                                ),
                              ),
                              TextSpan(
                                text: ' for Continue !',
                              ),
                            ],
                          ),
                        ),
                        const VerticalSpacing(20),
                        Assets.images.fadLogo.svg(height: 100),
                        const VerticalSpacing(10),
                        const Align(
                          child: Text(
                            'Followers Advertisement Platform',
                            style: TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const VerticalSpacing(30),
                        AppTextFormField(
                          labelText: 'Email',
                          validator:
                              ValidationBuilder().required().email().build(),
                          hintText: 'Enter your email',
                          controller: controller.emailController,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(Icons.email_outlined),
                          ),
                        ),
                        const VerticalSpacing(20),
                        AppTextFormField(
                          labelText: 'Password',
                          validator: ValidationBuilder()
                              .required()
                              .minLength(8)
                              .build(),
                          hintText: 'Enter your password',
                          obscureText: controller.isPasswordVisible.value,
                          controller: controller.passwordController,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(Icons.lock_outline),
                          ),
                          suffixIcon: AppInkwell(
                            onTap: () {
                              controller.isPasswordVisible.value =
                                  !controller.isPasswordVisible.value;
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Icon(
                                controller.isPasswordVisible.value
                                    ? Icons.visibility
                                    : Icons.visibility_off_outlined,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        const VerticalSpacing(10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: controller.isRemember.value,
                                  onChanged: (value) {
                                    if (controller
                                        .emailController.text.isNotEmpty) {
                                      controller.isRemember.value =
                                          value ?? false;
                                      if (controller.isRemember.value) {
                                        controller.saveCredential();
                                      } else {
                                        Get.find<Preferences>()
                                            .remove(Preference.email);
                                      }
                                    } else {
                                      AppUtils.showErrorSnackbar(
                                        message: 'Email field is empty',
                                      );
                                    }
                                  },
                                ),
                                const Text('Remember '),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.forgotPasswordScreen);
                              },
                              child: const Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const VerticalSpacing(10),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: AppOutlinedButton.blue(
                            text: 'Sign in',
                            onPressed: () async {
                              if (!AppUtils.validateForm(controller.formKey))
                                return;
                              UiHelper.showloaderdialog(context);
                              final isSuccess = await controller.login();
                              if (!context.mounted) return;
                              Navigator.pop(
                                Get.overlayContext!,
                              );
                              Navigator.pop(
                                Get.overlayContext!,
                              );
                              if (controller.isNavigateVerifyScreen.value) {
                                ForgotPasswordInitializer.initialize();
                                Get.toNamed(
                                  AppRoutes.otpVerifyScreen,
                                  arguments: OtpVerifyScreenParam(
                                    isOtpForForgotPassword: false,
                                    email: controller.emailController.text,
                                  ),
                                );
                                return;
                              }
                              if (isSuccess) {
                                Get.offAllNamed(AppRoutes.homeScreen);
                                return;
                              }
                            },
                          ),
                        ),
                        const VerticalSpacing(15),
                        Column(
                          children: [
                            const Text("Don't Have Account?"),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: AppOutlinedButton.blue(
                                text: 'Create Account',
                                onPressed: () {
                                  Get.toNamed(
                                    AppRoutes.signUp,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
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
  }
}
