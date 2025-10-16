import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travelnow/utils/constants/image_strings.dart';
import 'package:travelnow/utils/constants/text_strings.dart';
import '../../controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.put(OnboardingController());

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // PageView with three separate page widgets (uses your constants directly)
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              _OnboardingPage(
                image: CustomImages.onBoardingImage1,
                title: CustomTexts.onBoardingTitle1,
                subtitle: CustomTexts.onBoardingTitle1,
              ),
              _OnboardingPage(
                image: CustomImages.onBoardingImage2,
                title: CustomTexts.onBoardingTitle2,
                subtitle: CustomTexts.onBoardingTitle2,
              ),
              _OnboardingPage(
                image: CustomImages.onBoardingImage3,
                title: CustomTexts.onBoardingTitle3,
                subtitle: CustomTexts.onBoardingTitle3,
              ),
            ],
          ),

          // Dots
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Obx(() {
              final int index = controller.currentIndex.value;
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(controller.totalPages, (dotIndex) {
                  final bool active = index == dotIndex;
                  return GestureDetector(
                    onTap: () => controller.dotNavigationClick(dotIndex),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      width: active ? 18 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? Colors.white : Colors.white38,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
                }),
              );
            }),
          ),

          // Controls: Back / Skip / Next
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Obx(() {
              final int index = controller.currentIndex.value;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back
                  if (index > 0)
                    TextButton(
                      onPressed: () => controller.dotNavigationClick(index - 1),
                      child: const Text(
                        'Back',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  else
                    const SizedBox(width: 64),

                  // Skip
                  TextButton(
                    onPressed: controller.skipPage,
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  // Next / Done
                  TextButton(
                    onPressed: () {
                      if (index == controller.totalPages - 1) {
                        // finished - navigate as needed
                        // e.g. Get.offAllNamed(AppRoutes.LOGIN);
                      } else {
                        controller.nextPage();
                      }
                    },
                    child: Text(
                      index == controller.totalPages - 1 ? 'Done' : 'Next',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Reusable page widget that uses your project constants directly.
class _OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _OnboardingPage({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),
        Container(color: Colors.black.withOpacity(0.45)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white70, fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
