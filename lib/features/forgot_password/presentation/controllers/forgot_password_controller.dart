import 'package:FAD/features/forgot_password/data/source/forgot_password_remote_source.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  ForgotPasswordController({required this.remoteSource});
  final ForgotPasswordRemoteSource remoteSource;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  @override
  void onInit() {
    super.onInit();
    emailController =
        TextEditingController(text: kDebugMode ? 'sobinr2000@gmail.com' : '');
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
  }

  Future<bool> sendEmail() async {
    final result = await remoteSource.sendEmail(
      email: emailController.text,
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        return true;
      },
    );
  }
}
