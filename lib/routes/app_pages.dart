import 'package:get/get.dart';

import 'app_routes.dart';

// AppPages should never be instantiated
abstract class AppPages {
  AppPages._();

  // The initial route is defined here
  static const INITIAL = AppRoutes.INITIAL;

  static final routes = <GetPage>[
    // SPLASH SCREEN

    // HOME SCREEN
    // GetPage(
    //   name: Routes.HOME,
    //   page: () => const HomeView(),
    //   binding: HomeBinding(),
    //   transition: Transition.fadeIn,
    // ),
    // // -----------------------------------------------------------------------
    // // LOGIN SCREEN
    // GetPage(
    //   name: Routes.LOGIN,
    //   page: () => const LoginView(),
    //   binding: LoginBinding(),
    //   transition: Transition.rightToLeft,
    // ),
    // -----------------------------------------------------------------------
    // Add other routes here:
    // GetPage(
    //   name: Routes.SETTINGS,
    //   page: () => const SettingsView(),
    //   binding: SettingsBinding(),
    // ),
  ];
}
