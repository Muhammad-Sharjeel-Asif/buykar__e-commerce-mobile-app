import 'package:buykar/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = OnboardingController.instance;
    return Positioned(
      bottom: BDeviceHelper.getBottomNavigationBarHeight(),
      left: 0,
      right: 0,
      child: BElevatedButton(
        onPress: controller.nextPageBtn,
        child: Obx(
          () =>
              Text(controller.selectedInd.value == 2 ? 'Get Started' : 'Next'),
        ),
      ),
    );
  }
}
