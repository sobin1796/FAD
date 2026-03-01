import 'package:get/get.dart';
import 'package:FAD/features/otp_verify/data/source/otp_verify_remote_source.dart';
import 'package:FAD/features/otp_verify/presentation/controllers/otp_verify_controller.dart';

class OtpVerifyBindings extends Bindings{
  @override
  void dependencies() {
    Get
      ..lazyPut(() => OtpVerifyRemoteSource(Get.find()))
      ..put(
        OtpVerifyController(
          remoteSource: Get.find<OtpVerifyRemoteSource>(),
        ),
      );
  }

}
class OtpVerifyInitializer {

  static void initialize(){
        Get
      ..lazyPut(() => OtpVerifyRemoteSource(Get.find()))
      ..put(
        OtpVerifyController(
          remoteSource: Get.find<OtpVerifyRemoteSource>(),
        ),
      );
  }
  static void destroy(){
        Get
      ..delete<OtpVerifyRemoteSource>()
      ..delete<OtpVerifyController>();

  }
}