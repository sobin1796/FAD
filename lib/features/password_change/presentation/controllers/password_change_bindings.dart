import 'package:get/get.dart';
import 'package:FAD/features/password_change/data/source/password_change_remote_source.dart';
import 'package:FAD/features/password_change/presentation/controllers/password_change_controller.dart';

class PasswordChangeBindings extends Bindings{
  @override
  void dependencies() {
    Get
      ..lazyPut(() => PasswordChangeRemoteSource(Get.find()))
      ..put(
        PasswordChangeController(
          remoteSource: Get.find<PasswordChangeRemoteSource>(),
        ),
      );
  }

}
class PasswordChangeInitializer {

  static void initialize(){
        Get
      ..lazyPut(() => PasswordChangeRemoteSource(Get.find()))
      ..put(
        PasswordChangeController(
          remoteSource: Get.find<PasswordChangeRemoteSource>(),
        ),
      );
  }
  static void destroy(){
        Get
      ..delete<PasswordChangeRemoteSource>()
      ..delete<PasswordChangeController>();

  }
}