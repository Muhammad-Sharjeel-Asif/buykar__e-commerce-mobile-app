import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BProductRepository extends GetxController {
  static BProductRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // Used on the Home screen "Popular Products" grid
  Future<List<BProductModel>> getFeaturedProducts({int? limit = 8}) async {
    try {
      final snapshot = await _db
          .collection(BKeys.productCollection)
          .where('isFeatured', isEqualTo: true)
          .get();

      List<BProductModel> productList = snapshot.docs
          .map((e) => BProductModel.fromSnapshot(e))
          .toList();

      return productList;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching featured products';
    }
  }

  // Used on the All Products screen — supports pagination
  Future<List<BProductModel>> getAllProducts({
    int limit = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _db
          .collection(BKeys.productCollection)
          .orderBy('title')
          .limit(limit);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }
      final snapshot = await query.get();

      return snapshot.docs
          .map(
            (e) => BProductModel.fromSnapshot(
              e as DocumentSnapshot<Map<String, dynamic>>,
            ),
          )
          .toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching products';
    }
  }

  // Used on the brand-only products screen

  Future<List<BProductModel>> getProductByBrand(String brandId) async {
    try {
      final snapshot = await _db
          .collection(BKeys.productCollection)
          .where('brand.id', isEqualTo: brandId)
          .get();
      return snapshot.docs.map((e) => BProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching brand products';
    }
  }

  // Used on sub-category and brand product listing screens
  Future<List<BProductModel>> getProductByCategory(String categoryId) async {
    try {
      final snapshot = await _db
          .collection(BKeys.productCollection)
          .where('categoryIds', arrayContains: categoryId)
          .get();
      return snapshot.docs.map((e) => BProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching category products';
    }
  }

  // Used by the search bar
  Future<List<BProductModel>> getSearchProducts(String query) async {
    try {
      final q = query.trim();
      if (q.isEmpty) return [];

      // Build a capitalised variant: 'nike' -> 'Nike'
      final qCap =
          q[0].toUpperCase() +
          (q.length > 1 ? q.substring(1).toLowerCase() : '');

      // Run both queries in parallel to minimise latency
      final futures = <Future<QuerySnapshot<Map<String, dynamic>>>>[
        _db
            .collection(BKeys.productCollection)
            .where('title', isGreaterThanOrEqualTo: qCap)
            .where('title', isLessThan: '${qCap}z')
            .get(),
      ];

      // Only add the lowercase query when it differs from the capitalised one
      if (q != qCap) {
        futures.add(
          _db
              .collection(BKeys.productCollection)
              .where('title', isGreaterThanOrEqualTo: q)
              .where('title', isLessThan: '${q}z')
              .get(),
        );
      }

      final snapshots = await Future.wait(futures);

      // Merge using a Map to deduplicate by product ID
      final Map<String, BProductModel> deduped = {};
      for (final snapshot in snapshots) {
        for (final doc in snapshot.docs) {
          final product = BProductModel.fromSnapshot(doc);
          deduped[product.id] = product;
        }
      }

      return deduped.values.toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while searching';
    }
  }

  Future<List<BProductModel>> getProductsByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    try {
      final List<BProductModel> results = [];

      for (int i = 0; i < ids.length; i += 30) {
        final batch = ids.sublist(
          i,
          (i + 30) > ids.length ? ids.length : (i + 30),
        );
        final snapshot = await _db
            .collection(BKeys.productCollection)
            .where(FieldPath.documentId, whereIn: batch)
            .get();
        results.addAll(snapshot.docs.map((e) => BProductModel.fromSnapshot(e)));
      }
      return results;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching wishlist products';
    }
  }

  Future<int> getProductCountByBrand(String brandId) async {
    try {
      final snapshot = await _db
          .collection(BKeys.productCollection)
          .where('brand.id', isEqualTo: brandId)
          .count()
          .get();
      return snapshot.count ?? 0;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while counting brand products';
    }
  }
}
