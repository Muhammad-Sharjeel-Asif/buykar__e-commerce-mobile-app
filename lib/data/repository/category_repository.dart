// Fetches categories from Firestore. Uses caching (RxList) to avoid

import 'package:buykar/features/shop/models/category_model.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BCategoryRepository extends GetxController {
  static BCategoryRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // Fetches all top-level featured categories (parentId == '')
  Future<List<BCategoryModel>> getFeaturedCategories() async {
    try {
      final snapshot = await _db
          .collection(BKeys.categoryCollection)
          .where('isFeatured', isEqualTo: true)
          // .where('parentId', isEqualTo: '')
          .get();

      return snapshot.docs
          .map((e) => BCategoryModel.fromSnapshot(e))
          .where((cat) => cat.parentId.isEmpty)
          .toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching featured categories';
    }
  }

  // Fetches sub-categories for a given parent category id
  Future<List<BCategoryModel>> getSubCategories(String categoryId) async {
    try {
      final snapshot = await _db
          .collection(BKeys.categoryCollection)
          .where('parentId', isEqualTo: categoryId)
          .get();

      return snapshot.docs.map((e) => BCategoryModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching subcategories';
    }
  }
}
