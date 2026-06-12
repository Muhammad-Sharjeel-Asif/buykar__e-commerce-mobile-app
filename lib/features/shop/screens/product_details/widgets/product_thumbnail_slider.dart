import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/icons/circular_icon.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/shop/controllers/product_detail_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BProductDetailThumbnailSlider extends StatelessWidget {
  const BProductDetailThumbnailSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BProductDetailController.instance;
    final bool dark = BHelperFunctions.isDarkMode(context);

    final images = ctrl.allImages;

    return Container(
      color: dark ? BColors.dark : BColors.light,
      child: Stack(
        children: [

          Obx(() {
            final imageUrl = ctrl.currentMainImage;
            final isNetwork =
                imageUrl.isNotEmpty && imageUrl.startsWith('http');

            return SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(BSizes.productImageRadius * 2),
                child: Center(
                  child: isNetwork
                      ? Image.network(
                          imageUrl,
                          fit: BoxFit.contain,
                          loadingBuilder: (ctx, child, progress) {
                            if (progress == null) return child;
                            return SizedBox.expand(
                              child: Container(
                                color: BColors.grey.withValues(alpha: 0.3),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value: progress.expectedTotalBytes != null
                                        ? progress.cumulativeBytesLoaded /
                                            progress.expectedTotalBytes!
                                        : null,
                                    strokeWidth: 2,
                                    color: BColors.primary,
                                  ),
                                ),
                              ),
                            );
                          },
                          errorBuilder: (_, _, _) => Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.image_not_supported_outlined,
                                  size: 64, color: BColors.grey),
                              SizedBox(height: BSizes.sm),
                              Text('Image unavailable',
                                  style: TextStyle(color: BColors.grey)),
                            ],
                          ),
                        )
                      : imageUrl.isEmpty
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.inventory_2_outlined,
                                    size: 64, color: BColors.grey),
                                SizedBox(height: BSizes.sm),
                                Text('No image',
                                    style: TextStyle(color: BColors.grey)),
                              ],
                            )
                          : Image.asset(
                              imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => Icon(
                                Icons.image_not_supported_outlined,
                                size: 64,
                                color: BColors.grey,
                              ),
                            ),
                ),
              ),
            );
          }),

          if (images.length > 1)
            Positioned(
              bottom: 30,
              left: BSizes.defaultSpace,
              right: 0,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: images.length,
                  separatorBuilder: (_, _) =>
                      SizedBox(width: BSizes.spaceBtwItems),
                  itemBuilder: (_, index) {
                    final url = images[index];
                    final isNetwork =
                        url.isNotEmpty && url.startsWith('http');

                    return GestureDetector(
                      onTap: () => ctrl.selectedImageIndex.value = index,
                      child: Obx(() {
                        final isSelected =
                            ctrl.selectedImageIndex.value == index;
                        return BRoundedContainer(
                          width: 80,
                          padding: EdgeInsets.all(BSizes.sm),
                          backgroundColor:
                              dark ? BColors.dark : BColors.white,
                          showBorder: true,
                          borderColor: isSelected
                              ? BColors.primary
                              : Colors.transparent,
                          child: url.isEmpty
                              ? Icon(Icons.image_outlined,
                                  color: BColors.grey)
                              : isNetwork
                                  ? Image.network(
                                      url,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, _, _) => Icon(
                                        Icons.broken_image_outlined,
                                        color: BColors.grey,
                                      ),
                                    )
                                  : Image.asset(
                                      url,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, _, _) => Icon(
                                        Icons.broken_image_outlined,
                                        color: BColors.grey,
                                      ),
                                    ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),

          BAppBar(
            isBackArrow: true,
            actions: [
              Obx(() {
                final wishlisted = ctrl.isWishlisted;
                return BCircularIcon(
                  icon: wishlisted ? Iconsax.heart5 : Iconsax.heart,
                  color: wishlisted ? BColors.error : null,
                  backgroundColor: Colors.transparent,
                  onPressed: ctrl.toggleWishlist,
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}