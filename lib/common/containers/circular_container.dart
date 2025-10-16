import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';

class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.radius = 400,
    this.padding = 0,
    this.width = 400,
    this.height = 400,
    this.child,
    this.backgroundColor = CustomColors.accent,
    this.margin,
  });

  final double? width, height;
  final double padding;
  final double radius;
  final EdgeInsets? margin;

  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
