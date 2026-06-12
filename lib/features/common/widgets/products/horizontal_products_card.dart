import 'package:buykar/features/common/widgets/images/rounded_image_banner.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/shop/controllers/wishlist_controller.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BHorizontalProductCard extends StatelessWidget {
  const BHorizontalProductCard({super.key, required this.product});

  final BProductModel product;

  @override
  Widget build(BuildContext context) {
    final wishCtrl = BWishListController.instance;
    final bool dark = BHelperFunctions.isDarkMode(context);

    return BRoundedContainer(
      height: 120,
      padding: EdgeInsets.all(BSizes.sm),
      backgroundColor: dark ? BColors.black : BColors.white,
      child: Stack(
        children: [
          /// Thumbnail
          SizedBox(
            height: 120,
            width: 120,
            child: BRoundedImageBanner(
              imageUrl: product.thumbnail,
              isNetworkImage: product.thumbnail.startsWith('http'),
            ),
          ),

          if (product.salePrice != null)
            Positioned(
              top: 12,
              child: BRoundedContainer(
                radius: BSizes.sm,
                padding: EdgeInsets.symmetric(
                  horizontal: BSizes.sm,
                  vertical: BSizes.xs,
                ),
                backgroundColor: BColors.yellow.withValues(alpha: 0.8),
                child: Text('${product.discountPrice.toStringAsFixed(0)}%'),
              ),
            ),

          Positioned(
            top: 0,
            right: 0,
            child: Obx(
              () => IconButton(
                onPressed: () => wishCtrl.toggleWishlist(product),
                icon: Icon(
                  wishCtrl.isWishlisted(product.id)
                      ? Iconsax.heart5
                      : Iconsax.heart,
                  color: wishCtrl.isWishlisted(product.id)
                      ? BColors.error
                      : BColors.darkGrey,
                  size: BSizes.iconMd,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
