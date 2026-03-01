import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/sign_in/presentation/controllers/sign_in_bindings.dart';
import 'package:FAD/features/sign_in/presentation/screens/sign_in_screen.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(
            // Ensures the image fills the background
            child: Assets.images.eduOnboarding.image(
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 26,), // optional padding
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Welcome To',
                    style: AppTextStyles.heading2,
                  ),
                  Text(
                    'Exam Sahayog',
                    style: AppTextStyles.heading2
                        .copyWith(color: AppColors.primaryBlue),
                  ),
                  const VerticalSpacing(10),
                  const Text(
                    'Say goodbye to boring study, Exam Sahayog,\nyour fun and friendly exam buddy!',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.regular,
                  ),
                  const VerticalSpacing(45),
                  AppOutlinedButton(
                    text: 'Sign In',
                    onPressed: () {
                      SignInInitializer.initialize();
                      Get.to(
                        () => const SignInScreen(), // Your destination widget
                        transition:
                            Transition.rightToLeft, // Slide from right to left
                        duration: const Duration(milliseconds: 300),
                      );
                    },
                  ),
                  const VerticalSpacing(16),
                  AppOutlinedButton.Outlined(
                    text: 'Register',
                    onPressed: () {
                      Get.toNamed(AppRoutes.signUp);
                    },
                  ),
                  VerticalSpacing(
                    MediaQuery.of(context).viewPadding.bottom + 40,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
