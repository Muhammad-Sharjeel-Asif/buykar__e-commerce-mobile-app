import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/shapes/circular_container.dart';
import 'package:buykar/features/shop/controllers/category_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BHomeCategory extends StatelessWidget {
  const BHomeCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final catCtrl = BCategoryController.instance;

    return Padding(
      padding: const EdgeInsets.only(left: BSizes.spaceBtwSections),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            BText.homeProductCategory,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: BColors.white),
          ),
          SizedBox(height: BSizes.spaceBtwItems / 2),

          Obx(() {
            final cats = catCtrl.featuredCategories;

            if (catCtrl.isLoading.value) {
              return SizedBox(
                height: 80,
                child: Center(
                  child: LinearProgressIndicator(
                    color: BColors.white,
                    backgroundColor: BColors.white.withValues(alpha: 0.3),
                  ),
                ),
              );
            }

            if (cats.isEmpty) {
              return SizedBox(
                height: 80,
                child: Center(
                  child: Text(
                    'No categories yet',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.apply(color: BColors.white),
                  ),
                ),
              );
            }

            return SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                separatorBuilder: (_, _) =>
                    SizedBox(width: BSizes.spaceBtwItems),
                itemCount: cats.length,
                itemBuilder: (_, index) {
                  final cat = cats[index];
                  final isNetwork = cat.image.startsWith('http');

                  return GestureDetector(
                    onTap: () => Get.toNamed(
                      BRouteNames.allProductsScreen,
                      arguments: {
                        'title': cat.name,
                        'categoryId': cat.id,
                      },
                    ),
                    child: Column(
                      children: [
                        BCircularContainer(
                          padding: EdgeInsets.all(BSizes.sm),
                          width: 56,
                          height: 56,
                          child: isNetwork
                              ? Image.network(
                                  cat.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Icon(
                                    Icons.category_outlined,
                                    color: BColors.primary,
                                  ),
                                )
                              : Image.asset(cat.image, fit: BoxFit.cover),
                        ),
                        SizedBox(height: BSizes.spaceBtwItems / 2),
                        Text(
                          cat.name,
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium!.apply(color: BColors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
