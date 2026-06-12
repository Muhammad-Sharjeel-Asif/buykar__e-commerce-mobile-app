import 'dart:async';
import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductSearchController extends GetxController {
  static BProductSearchController get instance => Get.find();

  final textController = TextEditingController();

  final RxList<BProductModel> results = <BProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasSearched = false.obs;
  final RxString searchQuery = ''.obs;

  final _productRepo = BProductRepository.instance;

  Timer? _debounce;

  void onSearchChanged(String query) {
    searchQuery.value = query;

    _debounce?.cancel();

    if (query.trim().isEmpty) {
      results.clear();
      hasSearched.value = false;
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      _search(query.trim());
    });
  }

  void clearSearch() {
    textController.clear();
    onSearchChanged('');
  }

  Future<void> _search(String query) async {
    try {
      isLoading.value = true;
      hasSearched.value = true;

      final products = await _productRepo.getSearchProducts(query);
      results.assignAll(products);
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Search Error',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    textController.dispose();
    _debounce?.cancel();
    super.onClose();
  }
}
