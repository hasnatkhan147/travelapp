import 'package:flutter/material.dart';
import 'package:travelnow/common/custom_shapes/curverd_edges/curved_edges.dart';

class TCurvedEdgesWidget extends StatelessWidget {
  const TCurvedEdgesWidget({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: TCustomCurve(), child: child);
  }
}
