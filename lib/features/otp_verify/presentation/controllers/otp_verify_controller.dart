import 'package:FAD/features/otp_verify/data/source/otp_verify_remote_source.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:get/get.dart';

class OtpVerifyController extends GetxController {
  OtpVerifyController({required this.remoteSource});
  final OtpVerifyRemoteSource remoteSource;

  Future<bool> sendEmailAndOtp({
    required String email,
    required int otpCode,
  }) async {
    final result = await remoteSource.sendEmailAndOtp(
      email: email,
      otp: otpCode,
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        if (r.data == 'false') {
          return false;
        } else {
          return true;
        }
      },
    );
  }
}
