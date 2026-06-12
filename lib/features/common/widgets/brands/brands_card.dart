import 'package:buykar/features/common/widgets/images/rounded_image_banner.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text/brand_text_verified_icon.dart';
import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/utils/constant/enums.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BBrandCard extends StatelessWidget {
  const BBrandCard({
    super.key,
    required this.brand,
    this.showBorder = true,
    this.onTap,
    this.fullWidth = false,
  });

  final BBrandModel brand;
  final bool showBorder, fullWidth;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: BRoundedContainer(
        width: fullWidth ? double.infinity : BSizes.brandCardWidth,
        height: BSizes.brandCardHeight,
        showBorder: showBorder,
        padding: EdgeInsets.symmetric(vertical: BSizes.md),
        backgroundColor: Colors.transparent,
        child: Row(
          // mainAxisAlignment: .start,
          children: [
            Flexible(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: BSizes.spaceBtwItems),
                child: BRoundedImageBanner(
                  imageUrl: brand.image,
                  isNetworkImage: brand.image.startsWith('http'),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
            // SizedBox(width: BSizes.spaceBtwItems / 2),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: .start,
                children: [
                  BBrandTextVerifyIcon(
                    title: brand.name,
                    brandTextSize: BTextSizes.large,
                  ),
                  Text(
                    brand.productCount != null
                        ? "${brand.productCount} products"
                        : 'View products',
                    style: Theme.of(context).textTheme.labelMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
