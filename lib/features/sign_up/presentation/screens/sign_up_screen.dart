import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/app_text_form_field.dart';
import 'package:FAD/features/forgot_password/presentation/controllers/forgot_password_bindings.dart';
import 'package:FAD/features/otp_verify/presentation/screens/otp_verify_screen.dart';
import 'package:FAD/features/sign_up/presentation/controllers/sign_up_controller.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';

class SignUpScreen extends GetView<SignUpController> {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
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
                          text: 'Start Your Journey, ',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(
                              text: 'with FAD',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const VerticalSpacing(20),
                      Assets.images.fadLogo.svg(height: 100),
                      const VerticalSpacing(10),
                      const Text(
                        'Followers Advertisement Platform',
                        style: TextStyle(
                          color: Colors.indigo,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const VerticalSpacing(30),
                      AppTextFormField(
                        labelText: 'Full Name',
                        validator: ValidationBuilder().required().build(),
                        hintText: 'Enter your email',
                        controller: controller.nameController,
                        prefixIcon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(Icons.person_outline),
                        ),
                      ),
                      const VerticalSpacing(20),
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
                        validator:
                            ValidationBuilder().required().maxLength(8).build(),
                        hintText: 'Enter your email',
                        controller: controller.passwordController,
                        prefixIcon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(Icons.lock_outline),
                        ),
                      ),
                      const VerticalSpacing(10),
                      const VerticalSpacing(10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: AppOutlinedButton.blue(
                          text: 'Sign up',
                          onPressed: () async {
                            if (!AppUtils.validateForm(controller.formKey))
                              return;
                            UiHelper.showloaderdialog(context);
                            final isSucess = await controller.signUp();
                            Navigator.pop(context);
                            if (isSucess) {
                              ForgotPasswordInitializer.initialize();
                              Get.toNamed(
                                AppRoutes.otpVerifyScreen,
                                arguments: OtpVerifyScreenParam(
                                  isOtpForForgotPassword: false,
                                  email: controller.emailController.text,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      const VerticalSpacing(15),
                      Column(
                        children: [
                          const Text('Already Have Account?'),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: AppOutlinedButton.blue(
                              text: 'Login',
                              onPressed: () {
                                Get.back();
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
    );
  }
}
