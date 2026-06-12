import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/widgets/products/vertical_products.dart';
import 'package:buykar/features/shop/controllers/search_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BSearchScreen extends StatelessWidget {
  const BSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BProductSearchController());
    final bool dark = BHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark ? BColors.darkerGrey : BColors.white,
        title: TextField(
          controller: ctrl.textController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search products...',
            border: InputBorder.none,
            hintStyle: Theme.of(
              context,
            ).textTheme.bodyMedium!.apply(color: BColors.grey),
          ),
          style: Theme.of(context).textTheme.bodyLarge,
          onChanged: ctrl.onSearchChanged,
        ),
        actions: [
          Obx(
            () => ctrl.searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Iconsax.close_circle),
                    onPressed: ctrl.clearSearch,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),

      body: Obx(() {
        if (!ctrl.hasSearched.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Iconsax.search_normal, size: 64, color: BColors.grey),
                SizedBox(height: BSizes.spaceBtwItems),
                Text(
                  'Search for anything',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.apply(color: BColors.grey),
                ),
              ],
            ),
          );
        }

        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.results.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Iconsax.search_zoom_out, size: 64, color: BColors.grey),
                SizedBox(height: BSizes.spaceBtwItems),
                Text(
                  'No products found',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: BSizes.spaceBtwItems / 2),
                Text(
                  'Try a different search term',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.apply(color: BColors.grey),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(BSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${ctrl.results.length} results',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.apply(color: BColors.grey),
              ),
              SizedBox(height: BSizes.spaceBtwItems),
              Expanded(
                child: BGridLayout(
                  itemCount: ctrl.results.length,
                  widgetCard: (_, index) =>
                      BVerticalProduct(product: ctrl.results[index]),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
