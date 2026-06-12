import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/products/horizontal_products_card.dart';
import 'package:buykar/features/common/widgets/text/brand_text_verified_icon.dart';
import 'package:buykar/features/common/widgets/text/product_price_text.dart';
import 'package:buykar/features/common/widgets/text/product_title.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BHorizontalProductTile extends StatelessWidget {
  const BHorizontalProductTile({super.key, required this.product});

  final BProductModel product;

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);
    final cartCtrl = BCartController.instance;

    return GestureDetector(
      onTap: () =>
          Get.toNamed(BRouteNames.productDetailScreen, arguments: product),

      child: Container(
        width: 310,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(BSizes.productImageRadius),
          color: dark ? BColors.dark : BColors.light,
        ),
        child: Row(
          children: [
            BHorizontalProductCard(product: product),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: BSizes.sm,
                  top: BSizes.sm,
                  bottom: BSizes.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    /// Product Title & Brand
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BProductTitle(title: product.title),
                        SizedBox(height: BSizes.spaceBtwItems / 2),
                        if (product.brand != null)
                          BBrandTextVerifyIcon(title: product.brand!.name),
                      ],
                    ),

                    /// Price & Add Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: BProductPrice(
                            price: (product.salePrice ?? product.price)
                                .toStringAsFixed(2),
                          ),
                        ),

                        GestureDetector(
                          onTap: () => cartCtrl.addToCart(product),
                          child: Container(
                            height: BSizes.iconLg * 1.2,
                            decoration: BoxDecoration(
                              color: BColors.black,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(BSizes.cardRadiusMd),
                                bottomRight: Radius.circular(
                                  BSizes.cardRadiusMd,
                                ),
                              ),
                            ),
                            child: Icon(Iconsax.add, color: BColors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
