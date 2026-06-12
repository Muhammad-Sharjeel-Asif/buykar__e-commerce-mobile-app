import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnboardingPage extends StatelessWidget {
  final String animation, title, subTitle;
  const OnboardingPage({
    super.key,
    required this.animation,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: BDeviceHelper.getAppBarHeight()),
      child: Column(
        children: [
          Lottie.asset(
            animation,
            renderCache: RenderCache.raster,
            frameRate: FrameRate(30),
          ),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          Text(
            subTitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
