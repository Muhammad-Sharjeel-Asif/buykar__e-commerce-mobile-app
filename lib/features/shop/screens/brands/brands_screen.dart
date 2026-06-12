// lib/features/shop/screens/brands/brands_screen.dart

import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/brands/brands_card.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/controllers/brand_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBrandsScreen extends StatelessWidget {
  const BBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BBrandController());

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Brands',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            children: [
              BSectionHeadingWithBtn(text: 'All Brands', showBtn: false),
              SizedBox(height: BSizes.spaceBtwItems),

              Obx(() {
                // Loading state
                if (ctrl.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                // Empty stateF
                if (ctrl.allBrands.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'No brands found',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  );
                }

                return BGridLayout(
                  mainAxisExtent: 150,
                  itemCount: ctrl.allBrands.length,
                  widgetCard: (_, index) {
                    final brand = ctrl.allBrands[index];
                    return BBrandCard(
                      brand: brand,
                      fullWidth: true,
                      onTap: () => Get.toNamed(
                        BRouteNames.brandOnlyProductScreen,
                        arguments: brand,
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
