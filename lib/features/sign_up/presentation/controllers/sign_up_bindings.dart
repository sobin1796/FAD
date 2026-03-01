import 'package:FAD/features/sign_up/data/source/sign_up_remote_source.dart';
import 'package:FAD/features/sign_up/presentation/controllers/sign_up_controller.dart';
import 'package:get/get.dart';

class SignUpBindings extends Bindings{
  @override
  void dependencies() {
    Get
      ..lazyPut(() => SignUpRemoteSource(Get.find()))
      ..put(
        SignUpController(
          remoteSource: Get.find<SignUpRemoteSource>(),
        ),
      );
  }

}
class SignUpInitializer {

  static void initialize(){
        Get
      ..lazyPut(() => SignUpRemoteSource(Get.find()))
      ..put(
        SignUpController(
          remoteSource: Get.find<SignUpRemoteSource>(),
        ),
      );
  }
  static void destroy(){
        Get
      ..delete<SignUpRemoteSource>()
      ..delete<SignUpController>();

  }
}