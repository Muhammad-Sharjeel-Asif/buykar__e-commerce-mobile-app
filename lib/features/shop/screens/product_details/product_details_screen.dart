import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/icons/circular_icon.dart';
import 'package:buykar/features/shop/controllers/product_detail_controller.dart';
import 'package:buykar/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:buykar/features/shop/screens/product_details/widgets/product_description.dart';
import 'package:buykar/features/shop/screens/product_details/widgets/product_metadata.dart';
import 'package:buykar/features/shop/screens/product_details/widgets/product_thumbnail_slider.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BProductDetailScreen extends StatelessWidget {
  const BProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BProductDetailController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            BProductDetailThumbnailSlider(),

            Padding(
              padding: BPadding.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BProductDetailMetaData(),
                  SizedBox(height: BSizes.spaceBtwSections / 1.5),

                  BProductAttribute(),

                  SizedBox(height: BSizes.spaceBtwSections),

                  // Bottom action row: Cart + Checkout
                  Row(
                    children: [
                      // "Add to Cart", adds item and stays on screen
                      Expanded(
                        child: Obx(
                          () => BElevatedButton(
                            // Disabled when out of stock
                            onPress: ctrl.isInStock ? ctrl.addToCart : null,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Iconsax.shopping_cart, size: 18),
                                SizedBox(width: BSizes.spaceBtwItems / 2),
                                Text(
                                  ctrl.isInStock
                                      ? 'Add to Cart'
                                      : 'Out of Stock',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: BSizes.spaceBtwItems),

                      // "Go to Cart" icon, navigates to cart screen
                      BCircularIcon(
                        icon: Iconsax.shopping_bag,
                        backgroundColor: BColors.primary,
                        color: BColors.white,
                        onPressed: () => Get.toNamed(BRouteNames.cartScreen),
                      ),
                    ],
                  ),

                  SizedBox(height: BSizes.spaceBtwSections),

                  BProductDetailDescription(),

                  SizedBox(height: BSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
