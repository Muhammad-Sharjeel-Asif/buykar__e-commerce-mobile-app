import 'package:buykar/features/common/widgets/shapes/circular_container.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_edge_container.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';

class BPrimaryHeader extends StatelessWidget {
  const BPrimaryHeader({super.key, required this.height, required this.child});

  final double height;

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BRoundedEdgesContainer(
      child: Container(
        color: BColors.primary,
        height: height,
        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -200,
              child: BCircularContainer(
                color: BColors.white.withValues(alpha: 0.1),
                width: (BDeviceHelper.getScreenHeight(context) * 0.4) - 60,
                height: (BDeviceHelper.getScreenHeight(context) * 0.4) - 60,
              ),
            ),

            Positioned(
              top: 50,
              right: -250,
              child: BCircularContainer(
                color: BColors.white.withValues(alpha: 0.1),
                width: BDeviceHelper.getScreenHeight(context) * 0.4,
                height: BDeviceHelper.getScreenHeight(context) * 0.4,
              ),
            ),

            child,
          ],
        ),
      ),
    );
  }
}
