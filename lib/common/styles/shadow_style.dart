import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';

class TShadowStyle {
  static const verticalProductShadow = BoxShadow(
    color: CustomColors.grey,
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 2),
  );

  static const horizontalProductShadow = BoxShadow(
    color: CustomColors.darkGrey,
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 2),
  );
}
