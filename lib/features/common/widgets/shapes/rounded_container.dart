import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BRoundedContainer extends StatelessWidget {
  const BRoundedContainer({
    super.key,
    this.width,
    this.height,
    this.radius = BSizes.cardRadiusLg,
    this.child,
    this.showBorder = false,
    this.borderColor = BColors.borderPrimary,
    this.backgroundColor = BColors.white,
    this.padding,
    this.margin,
  });

  final double? width, height;
  final double radius;
  final Widget? child;
  final bool showBorder;
  final Color borderColor, backgroundColor;
  final EdgeInsetsGeometry? padding, margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width, // default 0
      constraints: height != null
          ? BoxConstraints.tightFor(height: height)
          : null,
      padding: padding, // default 0
      margin: margin, // default 0
      decoration: BoxDecoration(
        color: backgroundColor, // default white
        borderRadius: BorderRadius.circular(
          radius,
        ), // default 16, which is card radius large
        border: showBorder /*false*/
            ? Border.all(color: borderColor)
            : null, // white color default
      ),
      child: child,
    );
  }
}
