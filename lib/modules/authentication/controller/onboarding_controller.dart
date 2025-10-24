import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travelnow/modules/authentication/view/onboarding/login1.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  // PageController used by the PageView
  final PageController pageController = PageController();

  // reactive current index
  final Rx<int> currentIndex = 0.obs;

  // total number of onboarding pages (update if you add/remove pages)
  final int totalPages = 3;

  void updatePageIndicator(int index) => currentIndex.value = index;

  void dotNavigationClick(int index) {
    if (index < 0 || index >= totalPages) return;
    currentIndex.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage() {
    final int next = currentIndex.value + 1;
    if (next >= totalPages) {
      Get.to(() => const Login1());
    } else {
      pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void skipPage() {
    final int last = totalPages - 1;
    currentIndex.value = last;
    pageController.jumpToPage(last);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
