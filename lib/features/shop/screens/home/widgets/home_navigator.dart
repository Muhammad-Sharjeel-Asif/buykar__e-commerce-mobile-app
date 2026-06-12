import 'package:buykar/features/shop/controllers/home_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BHomeBannerNavigator extends StatelessWidget {
  const BHomeBannerNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;

    bool dark = BHelperFunctions.isDarkMode(context);
    return Obx(
      () => SmoothPageIndicator(
        count: 6,
        effect: ExpandingDotsEffect(
          dotHeight: 6.0,
          dotColor: dark ? BColors.white : BColors.grey,
        ),
        controller: PageController(initialPage: controller.currIndex.value),
      ),
    );
  }
}
