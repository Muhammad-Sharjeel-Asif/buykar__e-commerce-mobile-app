import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BCounterCartIcon extends StatelessWidget {
  const BCounterCartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = BHelperFunctions.isDarkMode(context);
    // final cartCtrl = Get.put(BCartController());
    final cartCtrl = BCartController.instance;

    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.toNamed(BRouteNames.cartScreen),
          icon: Icon(Iconsax.shopping_cart, color: BColors.white),
        ),

        Positioned(
          right: 1,
          child: Obx(() {
            final counter = cartCtrl.totalCartItems;
            if (counter == 0) return SizedBox.shrink();
            return Container(
              height: BSizes.buttonHeight,
              width: BSizes.buttonHeight,
              decoration: BoxDecoration(
                color: isDark ? BColors.black : BColors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  counter.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    fontSizeFactor: 0.8,
                    color: isDark ? BColors.white : BColors.black,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
