import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final carouselController = CarouselSliderController();

  // final PageController pageController = PageController();

  RxInt currIndex = 0.obs;

  void onPageChange(index) {
    currIndex.value = index;
  }
}
