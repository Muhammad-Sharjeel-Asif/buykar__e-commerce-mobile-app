import 'package:buykar/features/common/widgets/icons/circular_icon.dart';
import 'package:buykar/features/common/widgets/images/rounded_image_banner.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text/brand_text_verified_icon.dart';
import 'package:buykar/features/common/widgets/text/product_price_text.dart';
import 'package:buykar/features/common/widgets/text/product_title.dart';
import 'package:buykar/features/shop/controllers/product_detail_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductDetailMetaData extends StatelessWidget {
  const BProductDetailMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BProductDetailController.instance;
    final product = ctrl.product;

    // price/stock/discount update when the user picks a different variation chip
    return Obx(() {
      final discount = ctrl.discountPercent;
      final hasDiscount = discount > 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price row
          Row(
            children: [
              // Discount badge, only visible when there is a sale price
              if (hasDiscount) ...[
                BRoundedContainer(
                  radius: BSizes.sm,
                  padding: EdgeInsets.symmetric(
                    horizontal: BSizes.sm,
                    vertical: BSizes.xs,
                  ),
                  backgroundColor: BColors.yellow.withValues(alpha: 0.8),
                  child: Text('$discount%'),
                ),
                SizedBox(width: BSizes.spaceBtwItems),

                // Crossed-out original price
                Text(
                  '\$${ctrl.originalPrice.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleSmall!.apply(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                SizedBox(width: BSizes.spaceBtwItems),
              ],

              // Sale / regular price
              BProductPrice(
                price: ctrl.currentPrice.toStringAsFixed(2),
                isLarge: true,
              ),

              const Spacer(),
              BCircularIcon(
                icon: Icons.share,
                backgroundColor: Colors.transparent,
                onPressed: () {},
              ),
            ],
          ),

          SizedBox(height: BSizes.spaceBtwItems / 1.5),

          // Product title
          BProductTitle(title: product.title),

          SizedBox(height: BSizes.spaceBtwItems / 1.5),

          // Stock status
          Row(
            children: [
              BProductTitle(title: 'Stock: '),
              Text(
                ctrl.isInStock
                    ? 'In Stock (${ctrl.currentStock})'
                    : 'Out of Stock',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: ctrl.isInStock ? BColors.success : BColors.error,
                ),
              ),
            ],
          ),

          SizedBox(height: BSizes.spaceBtwItems / 1.5),

          // Brand row, only shown if the product has a brand
          if (product.brand != null)
            Row(
              children: [
                // Brand logo from network
                if (product.brand!.image.isNotEmpty)
                  BRoundedImageBanner(
                    imageUrl: product.brand!.image,
                    height: 32,
                    width: 32,
                    isNetworkImage: product.brand!.image.startsWith('http'),
                  ),
                SizedBox(width: BSizes.spaceBtwItems),
                // Was hardcoded 'Bata'
                BBrandTextVerifyIcon(title: product.brand!.name),
              ],
            ),
        ],
      );
    });
  }
}
