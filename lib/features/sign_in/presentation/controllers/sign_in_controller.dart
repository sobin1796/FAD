import 'package:FAD/core/preferences/preferences.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/features/otp_verify/presentation/screens/otp_verify_screen.dart';
import 'package:FAD/features/sign_in/data/source/sign_in_remote_source.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignInController extends GetxController {
  SignInController({required this.remoteSource});
  final SignInRemoteSource remoteSource;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController nameController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxBool isPasswordVisible = false.obs;
  final RxBool isRemember = false.obs;
  final RxBool isNavigateVerifyScreen = false.obs;
  final RxBool forOtpVerify = false.obs;

  @override
  void onInit() {
    super.onInit();
    getEmail();
    emailController = TextEditingController(
      text: kDebugMode ? 'sobinr2000@gmail.com' : '',
    );
    passwordController =
        TextEditingController(text: kDebugMode ? 'Fad@1111' : '');
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  Future<bool> login() async {
    final result = await remoteSource.login(
      email: emailController.text,
      password: passwordController.text,
    );
    return result.fold(
      (l) async {
        if (l.message == 'Please verify your email') {
          final isSuccess = await resendOtp(email: emailController.text);
          if (isSuccess) {
            isNavigateVerifyScreen.value = true;
          }
        }
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        AppUtils.showSnackbar(message: r.message ?? '');
        return true;
      },
    );
  }

  Future<bool> resendOtp({required String email}) async {
    final result = await remoteSource.resendOtp(
      email: email,
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        Get.toNamed(
          AppRoutes.otpVerifyScreen,
          arguments: OtpVerifyScreenParam(
            isOtpForForgotPassword: false,
            email: emailController.text,
          ),
        );
        return true;
      },
    );
  }

  void saveCredential() {
    Get.find<Preferences>().saveString(
      Preference.email,
      emailController.text,
    );
  }

  Future<void> getEmail() async {
    final email =
        await Get.find<Preferences>().getString(Preference.email) ?? '';
    isRemember.value = email.isNotEmpty;
    if (isRemember.value) {
      emailController.text = email;
    }
  }
}
