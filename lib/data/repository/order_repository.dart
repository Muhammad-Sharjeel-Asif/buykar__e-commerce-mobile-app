import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/personalization/models/order_model.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BOrderRepository extends GetxController {
  static BOrderRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  String? get _uid => BAuthenticationRepository.instance.currentUser?.uid;

  Future<List<BOrderModel>> getUserOrder() async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return [];

    try {
      final snapshot = await _db
          .collection(BKeys.orderCollection)
          .where('userId', isEqualTo: uid)
          // .orderBy('orderDate', descending: true)
          .get();

      return snapshot.docs.map((e) => BOrderModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching order';
    }
  }

  Future<void> saveOrder(BOrderModel order) async {
    try {
      await _db
          .collection(BKeys.orderCollection)
          .doc(order.id)
          .set(order.toJSON());
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while saving order';
    }
  }
}
