import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';
import 'package:travelnow/utils/constants/image_strings.dart';
import 'package:travelnow/utils/constants/sizes.dart';
import 'package:travelnow/utils/helpers/helper_functions.dart';

class TCircularImage extends StatelessWidget {
  const TCircularImage({
    super.key,
    this.fit = BoxFit.cover,
    required this.image,
    this.isNetworkImage = false,
    this.backgroundColor,
    this.overlayColor,
    this.width = 56,
    this.height = 56,
    this.padding = CustomSizes.sm,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? backgroundColor, overlayColor;
  final double width, height, padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (CustomHelperFunctions.isDarkMode(context)
                ? CustomColors.black
                : CustomColors.white),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Image(
          fit: fit,
          image: isNetworkImage
              ? NetworkImage(image)
              : const AssetImage(CustomImages.appLogo) as ImageProvider,
          color: overlayColor,
        ),
      ),
    );
  }
}
