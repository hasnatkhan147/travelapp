import 'package:flutter/material.dart';
import 'package:travelnow/common/containers/circular_container.dart';
import 'package:travelnow/common/custom_shapes/curverd_edges/curved_edges_widget.dart';
import 'package:travelnow/utils/constants/colors.dart';

class TPrimaryHeaderWidget extends StatelessWidget {
  const TPrimaryHeaderWidget({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return TCurvedEdgesWidget(
      child: Container(
        color: CustomColors.primary,
        padding: const EdgeInsets.all(0),
        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -250,
              child: TCircularContainer(
                backgroundColor: CustomColors.textWhite.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 100,
              right: -300,
              child: TCircularContainer(
                backgroundColor: CustomColors.textWhite.withOpacity(0.1),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
