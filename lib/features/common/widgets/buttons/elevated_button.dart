import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';

class BElevatedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPress;
  const BElevatedButton({super.key, required this.onPress, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: BSizes.appBarHeight,
      width: BDeviceHelper.getScreenWidth(context),
      child: ElevatedButton(onPressed: onPress, child: child),
    );
  }
}
