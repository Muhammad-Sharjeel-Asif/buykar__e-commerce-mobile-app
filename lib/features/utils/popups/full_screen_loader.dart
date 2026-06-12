import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/widgets/loaders/animation_loader.dart';
import '../helpers/helper_functions.dart';

class BFullScreenLoader {
  static void openLoadingDialog(String text) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: BHelperFunctions.isDarkMode(Get.context!)
              ? BColors.dark
              : BColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              /// Extra Space
              const SizedBox(height: 250),

              /// Animation
              UAnimationLoader(text: text),
            ],
          ),
        ),
      ),
    );
  }

  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}
