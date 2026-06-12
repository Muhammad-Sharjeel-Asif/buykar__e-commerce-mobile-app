import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BCircularIcon extends StatelessWidget {
  const BCircularIcon({
    super.key,
    required this.icon,
    this.size = BSizes.iconMd,
    this.backgroundColor,
    this.onPressed,
    this.height,
    this.width,
    this.color,
  });

  final double? width, height, size;
  final IconData? icon;
  final Color? color, backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = BHelperFunctions.isDarkMode(context);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: (backgroundColor != null)
            ? backgroundColor
            : dark
            ? BColors.dark.withValues(alpha: 0.9)
            : BColors.light.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: size),
      ),
    );
  }
}
