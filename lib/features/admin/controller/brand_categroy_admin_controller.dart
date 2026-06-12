import 'dart:io';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BCategoryBrandAdminController extends GetxController {
  static BCategoryBrandAdminController get instance => Get.find();

  final _db = FirebaseFirestore.instance;
  final _picker = ImagePicker();

  // Category form
  final catFormKey = GlobalKey<FormState>();
  final catNameCtrl = TextEditingController();

  // parentId is left empty for top-level categories.
  final catParentCtrl = TextEditingController();
  final RxBool catIsFeatured = true.obs;
  final Rx<File?> catImage = Rx<File?>(null);

  // Brand form
  final brandFormKey = GlobalKey<FormState>();
  final brandNameCtrl = TextEditingController();
  final RxBool brandIsFeatured = true.obs;
  final Rx<File?> brandImage = Rx<File?>(null);

  // Loaded data (shown as reference in the form)
  final RxList<Map<String, dynamic>> existingCategories =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> existingBrands =
      <Map<String, dynamic>>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isUploading = false.obs;

  @override
  void onInit() {
    fetchExisting();
    super.onInit();
  }

  /// Loads existing categories and brands so you can see their IDs
  Future<void> fetchExisting() async {
    try {
      isLoading.value = true;
      final cats = await _db.collection(BKeys.categoryCollection).get();
      final brands = await _db.collection(BKeys.brandCollection).get();

      existingCategories.assignAll(
        cats.docs.map((d) => {'id': d.id, ...d.data()}).toList(),
      );
      existingBrands.assignAll(
        brands.docs.map((d) => {'id': d.id, ...d.data()}).toList(),
      );
    } catch (_) {
      // Collections don't exist yet, that's fine on first run
    } finally {
      isLoading.value = false;
    }
  }

  // Image helpers

  Future<void> pickCategoryImage() async {
    final f = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (f != null) catImage.value = File(f.path);
  }

  Future<void> pickBrandImage() async {
    final f = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (f != null) brandImage.value = File(f.path);
  }

  Future<String> _uploadImage(File file) async {
    final res = await BUserRepository.instance.uploadImage(file);
    return res.data['secure_url'] as String;
  }

  // Upload category

  Future<void> uploadCategory() async {
    if (!catFormKey.currentState!.validate()) return;
    if (catImage.value == null) {
      BSnackBarHelpers.warningSnackBar(
        title: 'No Image',
        message: 'Please pick a category image.',
      );
      return;
    }

    try {
      isUploading.value = true;
      BFullScreenLoader.openLoadingDialog('Saving category...');

      final imageUrl = await _uploadImage(catImage.value!);

      final doc = await _db.collection(BKeys.categoryCollection).add({
        'name': catNameCtrl.text.trim(),
        'image': imageUrl,
        'isFeatured': catIsFeatured.value,
        'parentId': catParentCtrl.text.trim(),
      });

      BFullScreenLoader.stopLoading();

      BSnackBarHelpers.successSnackBar(
        title: 'Category Saved!',
        message: 'ID: ${doc.id}',
      );

      catNameCtrl.clear();
      catParentCtrl.clear();
      catImage.value = null;
      catIsFeatured.value = true;

      fetchExisting();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
    } finally {
      isUploading.value = false;
    }
  }

  // Upload brand

  Future<void> uploadBrand() async {
    if (!brandFormKey.currentState!.validate()) return;
    if (brandImage.value == null) {
      BSnackBarHelpers.warningSnackBar(
        title: 'No Image',
        message: 'Please pick a brand logo.',
      );
      return;
    }

    try {
      isUploading.value = true;
      BFullScreenLoader.openLoadingDialog('Saving brand...');

      final imageUrl = await _uploadImage(brandImage.value!);

      final doc = await _db.collection(BKeys.brandCollection).add({
        'name': brandNameCtrl.text.trim(),
        'image': imageUrl,
        'isFeatured': brandIsFeatured.value,
        'productCount': 0,
      });

      BFullScreenLoader.stopLoading();

      BSnackBarHelpers.successSnackBar(
        title: 'Brand Saved!',
        message: 'ID: ${doc.id}',
      );

      brandNameCtrl.clear();
      brandImage.value = null;
      brandIsFeatured.value = true;

      fetchExisting();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
    } finally {
      isUploading.value = false;
    }
  }
}
