import 'package:buykar/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingNavigator extends StatelessWidget {
  const OnboardingNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = OnboardingController.instance;
    return Positioned(
      bottom: BDeviceHelper.getBottomNavigationBarHeight() * 4,
      left: BDeviceHelper.getScreenWidth(context) / 3,
      right: BDeviceHelper.getScreenWidth(context) / 3,
      child: SmoothPageIndicator(
        onDotClicked: controller.dotNavigatorUpdate,
        controller: controller.pageController,
        count: 3,
        effect: ExpandingDotsEffect(dotHeight: 6.0),
      ),
    );
  }
}
