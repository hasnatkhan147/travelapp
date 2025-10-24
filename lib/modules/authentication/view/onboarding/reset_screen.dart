import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travelnow/modules/authentication/view/onboarding/next_screen.dart';
import 'package:travelnow/modules/prc/roatation_controller.dart';

class ResetScreen extends GetView<RotationController> {
  const ResetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RotationController());

    return Scaffold(
      backgroundColor: const Color.fromRGBO(2, 23, 26, 1),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //  Left Character Image
                  Expanded(
                    flex: 2,
                    child: AnimatedBuilder(
                      animation: controller.animationController,
                      builder: (context, child) {
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001) // Adds perspective
                            ..rotateY(controller.animation.value * 2 * math.pi),
                          child: child,
                        );
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7yidAitsagREZczwB53Owl3kD9VcaM1kpXQ&s', // <-- put your man image here
                          height: constraints.maxHeight * 0.6,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 30),

                  //  Form Section
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(
                          255,
                          66,
                          1,
                          1,
                        ).withOpacity(0.05),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Register now",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 255, 249, 249),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Secure your spot in our upcoming live webinar",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 32),

                          TextFormField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white12,
                              hintText: "Full Name",
                              hintStyle: const TextStyle(color: Colors.white54),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 24),

                          TextFormField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white12,
                              hintText: "Email Address",
                              hintStyle: const TextStyle(color: Colors.white54),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 24),

                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.greenAccent[400],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const NextScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Next",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Powered by Vitor Forms",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
