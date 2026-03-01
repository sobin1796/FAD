import 'dart:async';
import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/common/app_extension.dart';
import 'package:FAD/features/common/app_outlined_button.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/custom_app_bar.dart';
import 'package:FAD/features/forgot_password/presentation/controllers/forgot_password_controller.dart';
import 'package:FAD/features/otp_verify/presentation/controllers/otp_verify_controller.dart';
import 'package:FAD/features/password_change/presentation/screens/password_change_screen.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:FAD/utlis/uihelper.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';

import 'package:pinput/pinput.dart';

class OtpVerifyScreenParam {
  OtpVerifyScreenParam({
    required this.isOtpForForgotPassword,
    required this.email,
    this.isUnVerified = false,
  });

  final bool isOtpForForgotPassword;
  final String email;
  final bool? isUnVerified;
}

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OnboardingFirstScreenSecondState();
}

class _OnboardingFirstScreenSecondState extends State<OtpVerifyScreen> {
  final emailController = Get.find<ForgotPasswordController>();
  late TextEditingController otpCodeController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Timer? _timer;
  late Duration timeLimit;
  final controller = Get.find<OtpVerifyController>();
  void startRecordingTimer() {
    timeLimit = const Duration(seconds: 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (timeLimit > Duration.zero) {
          timeLimit -= const Duration(seconds: 1);
        } else {
          _timer?.cancel();
          _timer = null;
        }
      });
    });
  }

  late OtpVerifyScreenParam args;
  @override
  void initState() {
    super.initState();
    args = Get.arguments as OtpVerifyScreenParam;
    startRecordingTimer();
    otpCodeController = TextEditingController()..addListener(updateButtonColor);
  }

  void updateButtonColor() => setState(() {});
  @override
  void dispose() {
    _timer?.cancel();
    otpCodeController
      ..removeListener(updateButtonColor)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var isAllFilled = otpCodeController.text.isNotEmpty;
    var timeLimitReached = timeLimit == Duration.zero;
    return Builder(
      builder: (context) {
        return AppScaffold(
          resizeToAvoidBottomInset: false,
          appBar: const CustomAppBar(),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const VerticalSpacing(16),
                    const Text(
                      'Enter Verification Code',
                      style: AppTextStyles.heading1,
                    ),
                    const VerticalSpacing(8),
                    const Text(
                      "We've sent a 6-digit code to your email. Enter the verification code below.",
                      style: TextStyle(fontSize: 14, color: AppColors.darkGray),
                    ),
                    const VerticalSpacing(24),
                    Pinput(
                      onCompleted: (value) async {
                        if (!AppUtils.validateForm(formKey)) return;
                        UiHelper.showloaderdialog(context);
                        if (!args.isOtpForForgotPassword) {
                          final isSuccess = await controller.sendEmailAndOtp(
                            otpCode: otpCodeController.text.toInit(),
                            email: args.email,
                          );
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          if (isSuccess) {
                            Get.offAllNamed(AppRoutes.loginPage);
                          }
                        } else {
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          Get.toNamed(
                            AppRoutes.passwordChangeScreen,
                            arguments: PasswordChangeScreenParam(
                              email: args.email,
                              otp: otpCodeController.text,
                            ),
                          );
                        }
                      },
                      preFilledWidget: Assets.images.empty.image(height: 10),
                      length: 6,
                      autofocus: true,
                      controller: otpCodeController,
                      validator: ValidationBuilder().minLength(6).build(),
                      crossAxisAlignment: CrossAxisAlignment.center,
                      errorTextStyle: const TextStyle(
                        fontSize: 12,
                        color: AppColors.red,
                      ),
                      defaultPinTheme: PinTheme(
                        width: 58.33,
                        height: 52,
                        textStyle: AppTextStyles.small
                            .copyWith(color: AppColors.black, fontSize: 16),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.darkGray,
                          ),
                        ),
                      ),
                    ),
                    const VerticalSpacing(32),
                    AppOutlinedButton.blue(
                      textColor: AppColors.white,
                      backgroundColor:
                          isAllFilled ? AppColors.primaryBlue : AppColors.gray,
                      text: 'Continue',
                      onPressed: () async {
                        if (!AppUtils.validateForm(formKey)) return;
                        UiHelper.showloaderdialog(context);
                        if (!args.isOtpForForgotPassword) {
                          final isSuccess = await controller.sendEmailAndOtp(
                            otpCode: otpCodeController.text.toInit(),
                            email: args.email,
                          );
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          if (isSuccess) {
                            Get.offAllNamed(AppRoutes.loginPage);
                          }
                        } else {
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          Get.toNamed(
                            AppRoutes.passwordChangeScreen,
                            arguments: PasswordChangeScreenParam(
                              email: args.email,
                              otp: otpCodeController.text,
                            ),
                          );
                        }
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text.rich(
                        TextSpan(
                          text: "Didn't receive code?",
                          style: AppTextStyles.small
                              .copyWith(color: AppColors.black, fontSize: 16),
                          children: [
                            TextSpan(
                              text: timeLimitReached
                                  ? ' Resend code'
                                  : ' Resend code in ${AppUtils.formatDuration(
                                      timeLimit,
                                    )}s',
                              style: AppTextStyles.semibold.copyWith(
                                fontSize: 14,
                                color: AppColors.red,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  if (timeLimit <= Duration.zero) {
                                    startRecordingTimer();
                                    ;
                                    await emailController.sendEmail();
                                  }
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
