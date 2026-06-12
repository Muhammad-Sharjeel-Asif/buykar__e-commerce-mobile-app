// Manages categories for the Store screen tab bar and Home screen category row.

import 'package:buykar/data/repository/category_repository.dart';
import 'package:buykar/features/shop/models/category_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BCategoryController extends GetxController {
  static BCategoryController get instance => Get.find();

  final RxBool isLoading = false.obs;
  final RxList<BCategoryModel> featuredCategories = <BCategoryModel>[].obs;
  final RxList<BCategoryModel> allCategories = <BCategoryModel>[].obs;

  final _categoryRepo = Get.put(BCategoryRepository());

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;

      // Fetch all categories from Firestore
      final allFetched = await _categoryRepo.getFeaturedCategories();

      // Store full list in allCategories
      allCategories.assignAll(allFetched);

      featuredCategories.assignAll(
        allFetched.where((e) => e.isFeatured).take(8).toList(),
      );
    } catch (e) {
      debugPrint('fetchCategories error: $e');
      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Returns sub-categories for a given category — used in Store tab bar
  Future<List<BCategoryModel>> getSubCategory(String categoryId) async {
    return await _categoryRepo.getSubCategories(categoryId);
  }
}
