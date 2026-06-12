import 'package:buykar/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingController controller = OnboardingController.instance;
    return Obx(
      () => controller.selectedInd.value == 2
          ? SizedBox()
          : Positioned(
              right: 0,
              top: BSizes.appBarHeight,
              child: TextButton(
                onPressed: controller.skipPageBtn,
                child: Text("Skip"),
              ),
            ),
    );
  }
}
