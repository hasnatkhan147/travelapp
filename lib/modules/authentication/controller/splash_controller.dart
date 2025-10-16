import 'package:get/get.dart';
import 'package:travelnow/routes/app_routes.dart';

class SplashController extends GetxController {
  // final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    // Start the main initialization process immediately when the controller is created
    initializeApp();
  }

  void initializeApp() async {
    await Future.delayed(const Duration(seconds: 1));

    bool isAuthenticated = await checkAuthenticationStatus();

    // Example: Fetch App Configuration from Backend
    // await fetchRemoteConfig();
    Get.offAllNamed(AppRoutes.ONBOARDING);
    if (isAuthenticated) {
      // Get.offAll(() => const HomeView());
    } else {
      // Get.offAll(() => const LoginView());
    }
  }

  Future<bool> checkAuthenticationStatus() async {
    // Usee SharedPreferences or secure storage
    // for a valid token, and optionally call a backend endpoint to validate it.
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    return true;
  }

  // Example function to simulate fetching configuration
  // Future<void> fetchRemoteConfig() async {
  //   // Call your API or remote config service here
  //   print('Fetching remote configuration...');
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   print('Remote configuration fetched.');
  // }
}
