import 'package:buykar/config/navigator/controller/navigator_controller.dart';
import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/shimmer/vertical_product_shimmer.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/products/vertical_products.dart';
import 'package:buykar/features/shop/controllers/wishlist_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BWishListScreen extends StatelessWidget {
  const BWishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishCtrl = BWishListController.instance;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      wishCtrl.loadWishlistProducts();
    });

    return Scaffold(
      appBar: BAppBar(
        title: Text(
          BText.wishList,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            icon: Icon(Iconsax.add, size: 24),
            onPressed: () => BAppNavigatorController.instance.index.value = 0,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      ),

      body: Obx(() {
        if (wishCtrl.isLoading.value) {
          return Padding(
            padding: BPadding.screenPadding,
            child: BVerticalProductShimmer(itemCount: 4,)
            
            // BGridLayout(
            //   itemCount: 4,
            //   widgetCard: (_, __) => const BVerticalProductShimmer(),
            // ),
          );
        }

        if (wishCtrl.wishListProducts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Iconsax.heart, size: 64, color: BColors.grey),
                SizedBox(height: BSizes.spaceBtwItems),
                Text(
                  'Your wishlist is empty',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: BSizes.spaceBtwItems / 2),
                Text(
                  'Tap the ♡ on any product to save it here',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.apply(color: BColors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        // Products grid
        return SingleChildScrollView(
          child: Padding(
            padding: BPadding.screenPadding,
            child: BGridLayout(
              itemCount: wishCtrl.wishListProducts.length,
              widgetCard: (_, index) =>
                  BVerticalProduct(product: wishCtrl.wishListProducts[index]),
            ),
          ),
        );
      }),
    );
  }
}
