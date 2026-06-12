import 'package:buykar/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:buykar/features/authentication/screens/onboarding/widgets/next_button.dart';
import 'package:buykar/features/authentication/screens/onboarding/widgets/onboarding_navigator.dart';
import 'package:buykar/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:buykar/features/authentication/screens/onboarding/widgets/skip_button.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BOnboardingScreen extends StatelessWidget {
  const BOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingController controller = Get.put(OnboardingController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: BSizes.defaultSpace),
        child: Stack(
          children: [
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePage,
              children: [
                OnboardingPage(
                  animation: BImages.onBoardingAnimation1,
                  title: BText.onBoardingTitle1,
                  subTitle: BText.onBoardingSubTitle1,
                ),
                OnboardingPage(
                  animation: BImages.onBoardingAnimation2,
                  title: BText.onBoardingTitle2,
                  subTitle: BText.onBoardingSubTitle2,
                ),
                OnboardingPage(
                  animation: BImages.onBoardingAnimation3,
                  title: BText.onBoardingTitle3,
                  subTitle: BText.onBoardingSubTitle3,
                ),
              ],
            ),

            OnboardingNavigator(),

            OnboardingNextButton(),

            OnboardingSkipButton(),
          ],
        ),
      ),
    );
  }
}
