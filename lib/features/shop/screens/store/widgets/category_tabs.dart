import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/shimmer/vertical_product_shimmer.dart';
import 'package:buykar/features/common/widgets/products/vertical_products.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/models/category_model.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BCategoryTab extends StatelessWidget {
  const BCategoryTab({super.key, required this.category});

  final BCategoryModel? category;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<BProductModel>>(
      future: category != null
          ? BProductRepository.instance.getProductByCategory(category!.id)
          : BProductRepository.instance.getFeaturedProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsets.all(BSizes.defaultSpace),
                child: BVerticalProductShimmer(itemCount: 4,),
                
                // BGridLayout(
                //   itemCount: 4,
                //   widgetCard: (_, _) => const BVerticalProductShimmer(),
                // ),
              ),
            ],
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final products = snapshot.data ?? [];

        return ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            Padding(
              padding: const EdgeInsets.all(BSizes.defaultSpace),
              child: Column(
                children: [
                  BSectionHeadingWithBtn(
                    text: category != null
                        ? '${category!.name} Products'
                        : BText.youMightLike,
                    btnText: 'View All',
                    onPress: () => Get.toNamed(
                      BRouteNames.allProductsScreen,
                      // arguments: category?.name ?? 'All Products',
                      arguments: 'All Products',
                    ),
                  ),
                  SizedBox(height: BSizes.spaceBtwItems),

                  if (products.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'No products in this category yet',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    )
                  else
                    BGridLayout(
                      itemCount: products.length > 4 ? 4 : products.length,
                      widgetCard: (_, index) =>
                          BVerticalProduct(product: products[index]),
                    ),

                  SizedBox(height: BSizes.spaceBtwItems / 2),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
