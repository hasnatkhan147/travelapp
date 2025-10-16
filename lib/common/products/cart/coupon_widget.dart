import 'package:flutter/material.dart';
import 'package:travelnow/common/containers/rounded_container.dart';
import 'package:travelnow/utils/constants/colors.dart';
import 'package:travelnow/utils/constants/sizes.dart';
import 'package:travelnow/utils/helpers/helper_functions.dart';

class TCouponCode extends StatelessWidget {
  const TCouponCode({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return TRoundedContainer(
      showBorder: true,
      backgroundColor: dark ? CustomColors.dark : Colors.white,
      padding: EdgeInsets.only(
        top: CustomSizes.sm,
        bottom: CustomSizes.sm,
        left: CustomSizes.md,
        right: CustomSizes.sm,
      ),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Have a Promo Code?',
                focusedBorder: InputBorder.none,
                hintStyle: TextStyle(
                  color: dark ? CustomColors.darkGrey : CustomColors.grey,
                ),
                border: InputBorder.none,
                errorBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
              ),
            ),
          ),

          /// Button
          SizedBox(
            width: 80,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: dark
                    ? CustomColors.white.withOpacity(0.5)
                    : CustomColors.dark.withOpacity(0.5),
                backgroundColor: CustomColors.grey.withOpacity(0.2),
                side: BorderSide(color: CustomColors.grey.withOpacity(0.1)),
              ),
              child: Text("Apply"),
            ),
          ),
        ],
      ),
    );
  }
}
