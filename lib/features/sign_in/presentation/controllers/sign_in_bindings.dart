import 'package:FAD/features/sign_in/data/source/sign_in_remote_source.dart';
import 'package:FAD/features/sign_in/presentation/controllers/sign_in_controller.dart';
import 'package:get/get.dart';

class SignInBindings extends Bindings{
  @override
  void dependencies() {
    Get
      ..lazyPut(() => SignInRemoteSource(Get.find()))
      ..put(
        SignInController(
          remoteSource: Get.find<SignInRemoteSource>(),
        ),
      );
  }

}
class SignInInitializer {

  static void initialize(){
        Get
      ..lazyPut(() => SignInRemoteSource(Get.find()))
      ..put(
        SignInController(
          remoteSource: Get.find<SignInRemoteSource>(),
        ),
      );
  }
  static void destroy(){
        Get
      ..delete<SignInRemoteSource>()
      ..delete<SignInController>();

  }
}