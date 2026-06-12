import 'package:buykar/features/common/widgets/images/rounded_image_banner.dart';
import 'package:buykar/features/shop/controllers/home_controller.dart';
import 'package:buykar/features/shop/screens/home/widgets/home_navigator.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class BPromoSlider extends StatelessWidget {
  const BPromoSlider({super.key, required this.banners});

  final List banners;

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;

    return Column(
      children: [
        CarouselSlider(
          carouselController: controller.carouselController,
          items: banners
              .map((banner) => BRoundedImageBanner(imageUrl: banner))
              .toList(),
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, reason) => controller.onPageChange(index),

            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),

            autoPlayCurve: Curves.easeInOut,
        enableInfiniteScroll: true

          ),
        ),
        SizedBox(height: BSizes.spaceBtwItems),
        BHomeBannerNavigator(),
      ],
    );
  }
}
