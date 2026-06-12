import 'dart:io';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BProductAdminPanelController extends GetxController {
  static BProductAdminPanelController get instance => Get.find();

  final _db = FirebaseFirestore.instance;
  final _picker = ImagePicker();

  // Form controllers
  final formKey = GlobalKey<FormState>();
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final salePriceCtrl = TextEditingController();
  final stockCtrl = TextEditingController();
  final brandIdCtrl = TextEditingController();
  final brandNameCtrl = TextEditingController();
  final brandImageCtrl =
      TextEditingController(); // Cloudinary URL of brand logo
  final categoryIdCtrl =
      TextEditingController(); // comma-separated category IDs

  // Loaded data for dropdowns
  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> brands = <Map<String, dynamic>>[].obs;
  final RxBool isLoadingDropdowns = false.obs;

  // Selected values
  final Rx<Map<String, dynamic>?> selectedCategory = Rx<Map<String, dynamic>?>(null);
  final Rx<Map<String, dynamic>?> selectedBrand = Rx<Map<String, dynamic>?>(null);

  @override
  void onInit() {
    fetchCategoriesAndBrands();
    super.onInit();
  }

  Future<void> fetchCategoriesAndBrands() async {
    try {
      isLoadingDropdowns.value = true;
      final catsSnap = await _db.collection(BKeys.categoryCollection).get();
      final brandsSnap = await _db.collection(BKeys.brandCollection).get();

      categories.assignAll(
        catsSnap.docs.map((d) => {'id': d.id, ...d.data()}).toList(),
      );
      brands.assignAll(
        brandsSnap.docs.map((d) => {'id': d.id, ...d.data()}).toList(),
      );
    } catch (_) {
      // Handle or ignore
    } finally {
      isLoadingDropdowns.value = false;
    }
  }

  // Image state
  final Rx<File?> thumbnail = Rx<File?>(null);
  final RxList<File> extraImages = <File>[].obs;

  // Toggles
  final RxBool isFeatured = false.obs;
  final RxBool isVariable = false.obs;
  final RxBool isUploading = false.obs;

  // Variation builder state
  // Attribute names and their values, e.g. {'Color': ['Red','Blue'], 'Size': ['S','M']}
  final RxMap<String, List<String>> attributes = <String, List<String>>{}.obs;

  // Each variation: {id, attributeValues, image(url), price, salePrice, stock}
  final RxList<Map<String, dynamic>> variations = <Map<String, dynamic>>[].obs;

  // Image picking

  Future<void> pickThumbnail() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (file != null) thumbnail.value = File(file.path);
  }

  Future<void> pickExtraImages() async {
    final files = await _picker.pickMultiImage(imageQuality: 80);
    extraImages.addAll(files.map((f) => File(f.path)));
  }

  void removeExtraImage(int index) => extraImages.removeAt(index);

  // Attribute management

  void addAttribute(String name, List<String> values) {
    attributes[name] = values;
    // Auto-generate all variation combinations when attributes change
    _generateVariations();
  }

  void removeAttribute(String name) {
    attributes.remove(name);
    _generateVariations();
  }

  /// Creates a variation entry for every possible combination of attribute values.
  /// e.g. Color:[Red,Blue] × Size:[S,M] → 4 variations
  void _generateVariations() {
    if (attributes.isEmpty) {
      variations.clear();
      return;
    }

    final keys = attributes.keys.toList();
    final values = attributes.values.toList();

    final List<Map<String, String>> combos = [{}];
    for (int i = 0; i < keys.length; i++) {
      final List<Map<String, String>> newCombos = [];
      for (final combo in combos) {
        for (final val in values[i]) {
          newCombos.add({...combo, keys[i]: val});
        }
      }
      combos
        ..clear()
        ..addAll(newCombos);
    }

    variations.assignAll(
      combos
          .asMap()
          .entries
          .map(
            (entry) => {
              'id': 'var_${entry.key + 1}',
              'attributeValues': entry.value,
              'image': '',
              'price': 0.0,
              'salePrice': null,
              'stock': 0,
              'description': '',
            },
          )
          .toList(),
    );
  }

  void updateVariation(int index, Map<String, dynamic> updated) {
    variations[index] = updated;
    variations.refresh();
  }

  // Upload

  Future<void> uploadProduct() async {
    if (!formKey.currentState!.validate()) return;
    if (thumbnail.value == null) {
      BSnackBarHelpers.warningSnackBar(
        title: 'No Thumbnail',
        message: 'Please pick a thumbnail image first.',
      );
      return;
    }

    try {
      BFullScreenLoader.openLoadingDialog('Uploading product...');

      // 1. Upload thumbnail to Cloudinary
      final thumbResponse = await BUserRepository.instance.uploadImage(
        thumbnail.value!,
      );
      final String thumbnailUrl = thumbResponse.data['secure_url'];

      // 2. Upload extra images to Cloudinary
      final List<String> imageUrls = [];
      for (final img in extraImages) {
        final res = await BUserRepository.instance.uploadImage(img);
        imageUrls.add(res.data['secure_url'] as String);
      }

      // 3. Build brand map (only if brand selected)
      Map<String, dynamic>? brandMap;
      if (selectedBrand.value != null) {
        brandMap = {
          'id': selectedBrand.value!['id'],
          'name': selectedBrand.value!['name'] ?? '',
          'image': selectedBrand.value!['image'] ?? '',
          'isFeatured': selectedBrand.value!['isFeatured'] ?? false,
          'productCount': selectedBrand.value!['productCount'] ?? 0,
        };
      }

      // 4. Build category IDs list
      final catIds = selectedCategory.value != null
          ? [selectedCategory.value!['id'] as String]
          : <String>[];

      // 5. Build the Firestore document
      final Map<String, dynamic> productData = {
        'title': titleCtrl.text.trim(),
        'description': descCtrl.text.trim(),
        'price': double.parse(priceCtrl.text.trim()),
        'thumbnail': thumbnailUrl,
        'images': imageUrls,
        'stock': int.parse(stockCtrl.text.trim()),
        'isFeatured': isFeatured.value,
        'productType': isVariable.value ? 'variable' : 'simple',
        'categoryIds': catIds,
        'brand': ?brandMap,
        if (salePriceCtrl.text.trim().isNotEmpty)
          'salePrice': double.parse(salePriceCtrl.text.trim()),
        if (isVariable.value && attributes.isNotEmpty)
          'productAttributes': attributes.entries
              .map((e) => {'name': e.key, 'values': e.value})
              .toList(),
        if (isVariable.value && variations.isNotEmpty)
          'productVariations': variations.toList(),
      };

      // 6. Save to Firestore
      await _db.collection(BKeys.productCollection).add(productData);

      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.successSnackBar(
        title: 'Product Uploaded!',
        message: '"${titleCtrl.text.trim()}" is now live.',
      );

      _resetForm();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Upload Failed',
        message: e.toString(),
      );
    }
  }

  void _resetForm() {
    titleCtrl.clear();
    descCtrl.clear();
    priceCtrl.clear();
    salePriceCtrl.clear();
    stockCtrl.clear();
    brandIdCtrl.clear();
    brandNameCtrl.clear();
    brandImageCtrl.clear();
    categoryIdCtrl.clear();
    selectedCategory.value = null;
    selectedBrand.value = null;
    thumbnail.value = null;
    extraImages.clear();
    isFeatured.value = false;
    isVariable.value = false;
    attributes.clear();
    variations.clear();
  }
}
