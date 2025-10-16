import 'package:get/get_instance/src/bindings_interface.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // Global Services (Put them immediately and keep them)
    // eg: 
    // Get.put<AuthService>(AuthService(), permanent: true);
    // Get.put<StorageService>(StorageService(), permanent: true);
  }
}