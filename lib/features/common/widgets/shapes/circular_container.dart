import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';

class BCircularContainer extends StatelessWidget {
  final double height, width;
  final Color color;
  final EdgeInsetsGeometry? padding, margin;
  final Widget? child;

  const BCircularContainer({
    super.key,
    this.color = BColors.white,
    this.height = 400,
    this.width = 400,
    this.padding,
    this.margin,
    this.child,
    Color? backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      margin: margin,
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(1000),
      ),
      child: child,
    );
  }
}
