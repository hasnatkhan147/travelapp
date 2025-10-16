import 'package:get/get.dart';
import 'package:travelnow/modules/authentication/controller/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());

    // NOTE: For the splash screen, you often use Get.put() in the view
    // or Get.lazyPut() here, but the logic usually resides in onInit()
    // to start immediately.
  }
}
