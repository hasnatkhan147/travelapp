import 'package:flutter/widgets.dart';
import 'package:travelnow/utils/constants/colors.dart';

class CustomAppnameWithStyling extends StatelessWidget {
  const CustomAppnameWithStyling({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "Fit".toUpperCase(),
            style: TextStyle(
              fontSize: 40,
              color: CustomColors.secondary,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
            ),
          ),
          TextSpan(
            text: "Body".toUpperCase(),
            style: TextStyle(
              fontSize: 40,
              color: CustomColors.secondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
