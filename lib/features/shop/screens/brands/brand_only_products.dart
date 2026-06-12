import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/brands/brands_card.dart';
import 'package:buykar/features/common/widgets/products/products_sorter.dart';
import 'package:buykar/features/shop/controllers/brand_controller.dart';
import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBrandOnlyProduct extends StatelessWidget {
  const BBrandOnlyProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final BBrandModel brand = Get.arguments as BBrandModel;

    final ctrl = Get.put(BBrandController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctrl.fetchBrandProducts(brand.id);
    });

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          brand.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            children: [
              // Brand header card
              BBrandCard(brand: brand, fullWidth: true, showBorder: true),

              SizedBox(height: BSizes.spaceBtwSections),

              // Products grid with sort
              Obx(() {
                if (ctrl.isProductsLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (ctrl.brandProducts.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'No products found for ${brand.name}',
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return BProductSorter(
                  products: ctrl.brandProducts,
                  onSort: ctrl.sortProducts,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
