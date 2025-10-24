import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:travelnow/modules/authentication/view/onboarding/onboarding_screen.dart';
import 'package:travelnow/modules/prc/roatation_view.dart';
import 'package:travelnow/utils/constants/text_strings.dart';
import 'package:travelnow/utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowMaterialGrid: false,
      title: CustomTexts.appName,
      themeMode: ThemeMode.dark,
      theme: CustomAppTheme.lightTheme,
      darkTheme: CustomAppTheme.darkTheme,
      // initialBinding: GeneralBindings(),
      debugShowCheckedModeBanner: false,
      // initialBinding: GeneralBindings(),
      // initialRoute: AppPages.INITIAL,
      home: OnboardingScreen(),
      // getPages: AppPages.routes,
    );
  }
}
