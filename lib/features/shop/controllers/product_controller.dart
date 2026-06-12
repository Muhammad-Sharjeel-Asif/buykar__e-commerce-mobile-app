import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductController extends GetxController {
  static BProductController get instance => Get.find();

  final RxBool isLoading = false.obs;
  final RxBool isLoadingAllProducts = false.obs;
  final RxBool isLoadingCategoryProducts = false.obs;
  final RxList<BProductModel> featuredProducts = <BProductModel>[].obs;
  final RxList<BProductModel> allProducts = <BProductModel>[].obs;
  final RxList<BProductModel> categoryProducts = <BProductModel>[].obs;

  final _productRepo = Get.put(BProductRepository());

  @override
  void onInit() {
    fetchFeaturedProducts();
    super.onInit();
  }

  Future<void> fetchFeaturedProducts() async {
    try {
      isLoading.value = true;
      final products = await _productRepo.getFeaturedProducts();
      featuredProducts.assignAll(products);
    } catch (e) {
      debugPrint('fetchFeaturedProducts error: $e');

      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAllProducts() async {
    try {
      isLoadingAllProducts.value = true;
      final products = await _productRepo.getAllProducts();
      allProducts.assignAll(products);
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    } finally {
      isLoadingAllProducts.value = false;
    }
  }

  Future<void> fetchProductsByCategory(String categoryId) async {
    try {
      isLoadingCategoryProducts.value = true;
      categoryProducts.clear();
      final products = await _productRepo.getProductByCategory(categoryId);
      categoryProducts.assignAll(products);
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    } finally {
      isLoadingCategoryProducts.value = false;
    }
  }

  void sortProduct(String sortMethod, List<BProductModel> products) {
    switch (sortMethod) {
      case 'Name':
        products.sort((a, b) => a.title.compareTo(b.title));
      case 'Lowest Price':
        products.sort(
          (a, b) => (a.salePrice ?? a.price).compareTo(b.salePrice ?? b.price),
        );
      case 'Highest Price':
        products.sort(
          (a, b) => (b.salePrice ?? b.price).compareTo(a.salePrice ?? a.price),
        );
      case 'New':
        break;
      case 'Old':
        break;
    }
  }
}
