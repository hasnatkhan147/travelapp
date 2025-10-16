import 'package:flutter/material.dart';
import 'package:travelnow/utils/constants/colors.dart';
import 'package:travelnow/utils/device/device_utility.dart';
import 'package:travelnow/utils/helpers/helper_functions.dart';

class TTabbar extends StatelessWidget implements PreferredSizeWidget {
  const TTabbar({super.key, required this.tabs});

  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? CustomColors.black : CustomColors.white,
      child: TabBar(
        indicatorColor: CustomColors.primary,
        isScrollable: true,
        labelColor: CustomHelperFunctions.isDarkMode(context)
            ? CustomColors.white
            : CustomColors.primary,
        unselectedLabelColor: CustomColors.darkerGrey,
        tabs: tabs,
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(CustomDeviceUtils.getAppBarHeight());
}
