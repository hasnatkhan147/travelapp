import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';

class CustomContainerWithBorder extends StatelessWidget {
  const CustomContainerWithBorder({
    super.key,
    required this.child,
    this.borderColor,
    this.backgroundColor,
    this.onPressed,
    this.height,
    this.width,
    this.padding,
    this.borderRadius,
  });
  final double? height, width, padding, borderRadius;
  final VoidCallback? onPressed;
  final Widget child;
  final Color? borderColor, backgroundColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(padding ?? 7),
        height: height ?? 20,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          border: BoxBorder.all(
            width: 1,
            color: borderColor ?? CustomColors.primary,
          ),
          color: backgroundColor ?? CustomColors.primary,
        ),
        child: child,
      ),
    );
  }
}
