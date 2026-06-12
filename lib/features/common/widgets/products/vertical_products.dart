import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/shadow/shadow.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text/brand_text_verified_icon.dart';
import 'package:buykar/features/common/widgets/text/product_price_text.dart';
import 'package:buykar/features/common/widgets/text/product_title.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/shop/controllers/wishlist_controller.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BVerticalProduct extends StatelessWidget {
  const BVerticalProduct({super.key, required this.product});

  final BProductModel product;

  @override
  Widget build(BuildContext context) {
    // final cartCtrl = Get.put(BCartController());
    final cartCtrl = BCartController.instance;
    // final wishlisCtrl = Get.put(BWishListController());
    final wishlisCtrl = BWishListController.instance;

    bool dark = BHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () =>
          Get.toNamed(BRouteNames.productDetailScreen, arguments: product),
      child: Container(
        // width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: BShadow.verticalProductShadow,
          borderRadius: BorderRadius.circular(BSizes.productImageRadius),
          color: dark ? BColors.darkerGrey : BColors.grey,
        ),

        child: Column(
          crossAxisAlignment: .start,
          children: [
            Padding(
              padding: const EdgeInsets.all(BSizes.xs),
              child: BRoundedContainer(
                padding: EdgeInsets.all(BSizes.md),
                // width: 180,
                backgroundColor: dark ? BColors.black : BColors.white,
                child: Stack(
                  children: [
                    Center(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Image.network(
                          product.thumbnail,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) =>
                              Icon(Icons.image_not_supported),
                        ),
                      ),
                    ),

                    // Discount badge - only shown when salePrice exists
                    if (product.salePrice != null)
                      Positioned(
                        top: 12,
                        child: BRoundedContainer(
                          radius: BSizes.sm,
                          padding: EdgeInsets.symmetric(
                            horizontal: BSizes.sm,
                            vertical: BSizes.xs,
                          ),
                          backgroundColor: BColors.yellow.withValues(
                            alpha: 0.8,
                          ),
                          child: Text(
                            '${product.discountPrice.toStringAsFixed(0)}%',
                          ),
                        ),
                      ),

                    // Wishlist heart button
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Obx(
                        () => IconButton(
                          onPressed: () => wishlisCtrl.toggleWishlist(product),
                          icon: Icon(
                            wishlisCtrl.isWishlisted(product.id)
                                ? Iconsax.heart5
                                : Iconsax.heart,
                            color: wishlisCtrl.isWishlisted(product.id)
                                ? BColors.error
                                : BColors.darkGrey,
                            size: BSizes.iconMd,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: BSizes.spaceBtwItems/3),
            Padding(
              padding: const EdgeInsets.only(left: BSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BProductTitle(title: product.title),

                  if (product.brand != null)
                    BBrandTextVerifyIcon(
                      title: product.brand!.name,
                      textAlign: TextAlign.start,
                    ),

                  SizedBox(height: BSizes.spaceBtwItems / 2),

                  // Spacer(),
                ],
              ),
            ),

            Spacer(),

            Padding(
              padding: const EdgeInsets.only(left: BSizes.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BProductPrice(
                    price: (product.salePrice ?? product.price).toString(),
                  ),

                  GestureDetector(
                    onTap: () => cartCtrl.addToCart(product),
                    child: Container(
                      // width: BSizes.iconLg * 1.2,
                      height: BSizes.iconLg * 1.2,
                      decoration: BoxDecoration(
                        color: BColors.black,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(BSizes.cardRadiusMd),
                          bottomRight: Radius.circular(BSizes.cardRadiusMd),
                        ),
                      ),
                      child: Icon(Iconsax.add, color: BColors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // ),
      ),
    );
  }
}
