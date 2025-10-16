import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:travelnow/utils/constants/colors.dart';
import 'package:travelnow/utils/constants/sizes.dart';
import 'package:travelnow/utils/device/device_utility.dart';
import 'package:travelnow/utils/helpers/helper_functions.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: CustomSizes.defaultSpace,
    ),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: CustomDeviceUtils.getScreenWidth(context),
          padding: const EdgeInsets.all(CustomSizes.md),
          decoration: BoxDecoration(
            color: showBackground
                ? dark
                      ? CustomColors.dark
                      : CustomColors.white
                : Colors.transparent,
            borderRadius: BorderRadius.circular(CustomSizes.cardRadiusLg),
            border: showBorder ? Border.all(color: CustomColors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(icon, color: CustomColors.grey),
              const SizedBox(width: CustomSizes.spaceBtwItems),
              Text(text, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
