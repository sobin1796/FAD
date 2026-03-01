import 'package:FAD/features/sign_up/data/source/sign_up_remote_source.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  SignUpController({required this.remoteSource});
  final SignUpRemoteSource remoteSource;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  final RxBool isSeenPassword = false.obs;
  final RxBool isSeenConfirmPassword = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    emailController =
        TextEditingController(text: kDebugMode ? 'sobinr2000@gmail.com' : '');
    passwordController =
        TextEditingController(text: kDebugMode ? 'Fad@1111' : '');
    nameController = TextEditingController(text: kDebugMode ? 'Sobin Rai' : '');
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
  }

  Future<bool> signUp() async {
    final result = await remoteSource.signUp(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        if (r.data?.message == 'User already exists') {
          Get.back();
          AppUtils.showErrorSnackbar(
            message: 'User already exists, Please login',
          );
          // final isSuccess = await resendOtp(email: emailController.text);
          // if (isSuccess) {
          //   return true;
          // } else {
          //   return false;
          // }
          return false;
        } else {
          return true;
        }
      },
    );
  }
}
