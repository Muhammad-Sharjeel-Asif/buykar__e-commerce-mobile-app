import 'package:buykar/config/routes/router_names.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  final pageController = PageController();
  final storage = GetStorage();

  RxInt selectedInd = 0.obs;

  void updatePage(index) {
    selectedInd.value = index;
  }

  void dotNavigatorUpdate(index) {
    selectedInd.value = index;
    pageController.jumpToPage(index);
  }

  void nextPageBtn() {
    if (selectedInd.value == 2) {
      storage.write('isFirstTime', false);

      Get.offAllNamed(BRouteNames.logInScreen);
      return;
    }
    selectedInd.value++;
    pageController.jumpToPage(selectedInd.value);
  }

  void skipPageBtn() {
    selectedInd.value = 2;
    pageController.jumpToPage(selectedInd.value);
  }
}
