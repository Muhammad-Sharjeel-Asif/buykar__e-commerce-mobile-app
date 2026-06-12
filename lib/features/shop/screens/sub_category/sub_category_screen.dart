import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/controllers/sub_category_controller.dart';
import 'package:buykar/features/shop/screens/sub_category/widgets/horizontal_product.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BSubCategoryScreen extends StatelessWidget {
  const BSubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BSubCategoryController());

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          ctrl.parentCategory.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.subCategories.isEmpty) {
          return Center(
            child: Text(
              'No sub-categories found for ${ctrl.parentCategory.name}',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: BPadding.screenPadding,
            child: Column(
              children: ctrl.subCategories.map((subCat) {
                final products = ctrl.productsBySubCategory[subCat.id] ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sub-category heading + View All button
                    BSectionHeadingWithBtn(
                      text: subCat.name,
                      onPress: () => Get.toNamed(
                        BRouteNames.allProductsScreen,
                        // Navigate to all products filtered by this sub-category name
                        arguments: subCat.name,
                      ),
                    ),

                    SizedBox(height: BSizes.spaceBtwItems / 2),

                    if (products.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'No products in ${subCat.name}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      )
                    else
                      SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (_, _) =>
                              SizedBox(width: BSizes.spaceBtwItems / 2),
                          itemCount: products.length,
                          itemBuilder: (_, index) =>
                              BHorizontalProductTile(product: products[index]),
                        ),
                      ),

                    SizedBox(height: BSizes.spaceBtwSections),
                  ],
                );
              }).toList(),
            ),
          ),
        );
      }),
    );
  }
}
