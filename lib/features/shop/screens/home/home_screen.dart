import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/shimmer/vertical_product_shimmer.dart';
import 'package:buykar/features/common/widgets/products/vertical_products.dart';
import 'package:buykar/features/common/widgets/searchbar/custom_searchbar.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/shop/controllers/product_controller.dart';
import 'package:buykar/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:buykar/features/shop/screens/home/widgets/home_product_category.dart';
import 'package:buykar/features/shop/screens/home/widgets/primary_header.dart';
import 'package:buykar/features/shop/screens/home/widgets/promo_banner_slider.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BHomeScreen extends StatelessWidget {
  const BHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = BUserController.instance;
    final productCtrl = BProductController.instance;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// upper screen
            Stack(
              children: [
                SizedBox(
                  height: (BDeviceHelper.getScreenHeight(context) * 0.4 - 50),
                ),

                BPrimaryHeader(
                  height: (BDeviceHelper.getScreenHeight(context) * 0.4) - 60,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BHomeAppbar(
                        title1: BHelperFunctions.getGreetingMessage(),
                        showIcon: true,
                        isLoading: userController.isProfileLoading,
                        user: userController.user,
                      ),

                      SizedBox(height: BSizes.spaceBtwItems / 7),

                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: BHomeCategory(),
                      ),
                    ],
                  ),
                ),

                BSearchBar(),
              ],
            ),

            /// lower/product screen
            Padding(
              padding: EdgeInsetsGeometry.all(BSizes.defaultSpace),
              child: Column(
                children: [
                  BPromoSlider(
                    banners: [
                      BImages.banners1,
                      BImages.banners2,
                      BImages.banners3,
                      BImages.banners4,
                      BImages.banners5,
                      BImages.banners6,
                    ],
                  ),

                  SizedBox(height: BSizes.spaceBtwItems),

                  BSectionHeadingWithBtn(
                    text: 'Popular Products',
                    btnText: 'View All',
                    onPress: () => Get.toNamed(
                      BRouteNames.allProductsScreen,
                      arguments: 'Popular Products',
                    ),
                  ),
                  SizedBox(height: BSizes.spaceBtwItems),

                  Obx(() {
                    if (productCtrl.isLoading.value) {
                      return const BVerticalProductShimmer(itemCount: 4);
                    }
                    if (productCtrl.featuredProducts.isEmpty) {
                      return Center(child: Text('No product found'));
                    }

                    return BGridLayout(
                      mainAxisExtent: 290,
                      itemCount: productCtrl.featuredProducts.length,
                      widgetCard: (_, index) => BVerticalProduct(
                        product: productCtrl.featuredProducts[index],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
