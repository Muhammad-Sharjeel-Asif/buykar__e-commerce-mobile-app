import 'package:buykar/features/common/widgets/shapes/clipper/rounded_clipper.dart';
import 'package:flutter/material.dart';

class BRoundedEdgesContainer extends StatelessWidget {
  const BRoundedEdgesContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: BCustomRoundedEdges(), child: child);
  }
}
