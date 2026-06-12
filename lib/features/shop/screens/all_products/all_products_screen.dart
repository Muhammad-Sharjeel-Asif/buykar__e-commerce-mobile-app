import 'package:buykar/features/common/shimmer/vertical_product_shimmer.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/products/products_sorter.dart';
import 'package:buykar/features/shop/controllers/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BAllProductsScreen extends StatefulWidget {
  const BAllProductsScreen({super.key});

  @override
  State<BAllProductsScreen> createState() => _BAllProductsScreenState();
}

class _BAllProductsScreenState extends State<BAllProductsScreen> {
  late final String title;
  late final String? categoryId;
  late final BProductController ctrl;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      title = (args['title'] as String?) ?? 'Products';
      categoryId = args['categoryId'] as String?;
    } else {
      title = (args as String?) ?? 'All Products';
      categoryId = null;
    }

    ctrl = BProductController.instance;

    if (categoryId != null) {
      ctrl.fetchProductsByCategory(categoryId!);
    } else {
      ctrl.fetchAllProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(title, style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Obx(() {
            final isLoading = categoryId != null
                ? ctrl.isLoadingCategoryProducts.value
                : ctrl.isLoadingAllProducts.value;

            final products = categoryId != null
                ? ctrl.categoryProducts
                : ctrl.allProducts;

            if (isLoading) {
              return const BVerticalProductShimmer(itemCount: 6);
            }
            if (products.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Text(
                    'No products found',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              );
            }
            return BProductSorter(
              products: products,
              onSort: (method) => ctrl.sortProduct(method, products),
            );
          }),
        ),
      ),
    );
  }
}
