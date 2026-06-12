// lib/features/shop/controllers/brand_controller.dart

import 'package:buykar/data/repository/brand_repository.dart';
import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBrandController extends GetxController {
  static BBrandController get instance => Get.find();

  final _brandRepo = Get.put(BBrandRepository());
  final _productRepo = Get.put(BProductRepository());

  // All brands for the Brands screen grid
  final RxList<BBrandModel> allBrands = <BBrandModel>[].obs;

  // Featured brands for the Store screen
  final RxList<BBrandModel> featuredBrands = <BBrandModel>[].obs;

  // Products belonging to the currently viewed brand
  final RxList<BProductModel> brandProducts = <BProductModel>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isProductsLoading = false.obs;

  @override
  void onInit() {
    fetchAllBrands();
    super.onInit();
  }

  Future<void> fetchAllBrands() async {
    try {
      isLoading.value = true;
      final brands = await _brandRepo.getAllBrands();

      final brandsWithCounts = await Future.wait(
        brands.map((brand) async {
          final count = await _productRepo.getProductCountByBrand(brand.id);
          return BBrandModel(
            id: brand.id,
            name: brand.name,
            image: brand.image,
            isFeatured: brand.isFeatured,
            productCount: count,
          );
        }),
      );

      allBrands.assignAll(brandsWithCounts);

      featuredBrands.assignAll(
        brandsWithCounts.where((b) => b.isFeatured).take(6).toList(),
      );
    } catch (e) {
      debugPrint('fetchAllBrands error: $e');
      BSnackBarHelpers.errorSnackBar(
        title: 'Could not load brands',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Loads products for a specific brand.
  Future<void> fetchBrandProducts(String brandId) async {
    try {
      isProductsLoading.value = true;
      final products = await _productRepo.getProductByBrand(brandId);
      brandProducts.assignAll(products);
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Could not load products',
        message: e.toString(),
      );
    } finally {
      isProductsLoading.value = false;
    }
  }

  /// Sorts the brandProducts list in-memory.
  void sortProducts(String method) {
    switch (method) {
      case 'Name':
        brandProducts.sort((a, b) => a.title.compareTo(b.title));
      case 'Lowest Price':
        brandProducts.sort(
          (a, b) => (a.salePrice ?? a.price).compareTo(b.salePrice ?? b.price),
        );
      case 'Highest Price':
        brandProducts.sort(
          (a, b) => (b.salePrice ?? b.price).compareTo(a.salePrice ?? a.price),
        );
    }
  }
}
