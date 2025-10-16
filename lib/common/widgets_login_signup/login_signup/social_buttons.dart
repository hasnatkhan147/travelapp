import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';
import 'package:travelnow/utils/constants/image_strings.dart';

import '../../../utils/constants/sizes.dart';

class TSocialButtons extends StatelessWidget {
  const TSocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: CustomColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            //   onPressed: () => controller.googleSignin(),
            icon: const Image(
              height: CustomSizes.iconMd,
              width: CustomSizes.iconMd,
              image: AssetImage(CustomImages.googleLogo),
            ),
          ),
        ),
        const SizedBox(width: CustomSizes.spaceBtwItems),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: CustomColors.grey),
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Image(
                  height: CustomSizes.iconMd,
                  width: CustomSizes.iconMd,
                  image: AssetImage(CustomImages.facebookLogo),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
