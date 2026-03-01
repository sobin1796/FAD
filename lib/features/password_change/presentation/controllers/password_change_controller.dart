import 'package:FAD/features/password_change/data/source/password_change_remote_source.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordChangeController extends GetxController {
  PasswordChangeController({required this.remoteSource});
  final PasswordChangeRemoteSource remoteSource;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void onInit() {
    super.onInit();
    passwordController =
        TextEditingController(text: kDebugMode ? 'Password@123' : '');
    confirmPasswordController =
        TextEditingController(text: kDebugMode ? 'Password@123' : '');
  }

  @override
  void dispose() {
    super.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  Future<bool> sendNewPssword({
    required String email,
    required String token,
  }) async {
    final result = await remoteSource.sendNewPassword(
      email: email,
      token: token,
      newPassword: confirmPasswordController.text,
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        if (r.data!.success == false) {
          return false;
        } else {
          return true;
        }
      },
    );
  }
}
