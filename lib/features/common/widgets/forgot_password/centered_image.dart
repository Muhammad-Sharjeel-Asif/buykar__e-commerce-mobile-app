import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';

class BCenteredImage extends StatelessWidget {
  final String imgUrl;
  final double size;
  const BCenteredImage({super.key, required this.imgUrl, this.size = 0.4});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imgUrl,
      height: BDeviceHelper.getScreenHeight(context) * size,
    );
  }
}
