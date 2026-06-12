import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BBrandRepository extends GetxController {
  static BBrandRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<BBrandModel>> getAllBrands() async {
    try {
      final snapshot = await _db.collection(BKeys.brandCollection).get();
      final brands = snapshot.docs
          .map((e) => BBrandModel.fromSnapshot(e))
          .toList();
      brands.sort((a, b) => a.name.compareTo(b.name));
      return brands;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching brands';
    }
  }

  Future<List<BBrandModel>> getFeaturedBrands({int limit = 6}) async {
    try {
      final snapshot = await _db
          .collection(BKeys.brandCollection)
          .where('isFeatured', isEqualTo: true)
          .limit(limit)
          .get();
      return snapshot.docs.map((e) => BBrandModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong while fetching featured brands';
    }
  }
}
