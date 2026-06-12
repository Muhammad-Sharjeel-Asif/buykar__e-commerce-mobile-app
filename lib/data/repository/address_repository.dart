import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/personalization/models/address_model.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BAddressRespository extends GetxController {
  static BAddressRespository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  String get _uid => BAuthenticationRepository.instance.currentUser!.uid;

  CollectionReference get _addressCollection => _db
      .collection(BKeys.userCollection)
      .doc(_uid)
      .collection(BKeys.addressCollection);

  Future<List<BAddressModel>> getAddress() async {
    try {
      final snapshot = await _addressCollection.get();

      return snapshot.docs
          .map(
            (e) => BAddressModel.fromSnapshot(
              e as DocumentSnapshot<Map<String, dynamic>>,
            ),
          )
          .toList();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching address';
    }
  }

  Future<void> addAddress(BAddressModel address) async {
    try {
      final doc = await _addressCollection.add(address.toJSON());

      address.id = doc.id;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while adding address';
    }
  }

  Future<void> updateAddress(String addressId) async {
    try {
      final allAddress = await _addressCollection.get();
      final batch = _db.batch();

      for (var address in allAddress.docs) {
        batch.update(address.reference, {'isDefault': false});
      }

      batch.update(_addressCollection.doc(addressId), {'isDefault': true});
      await batch.commit();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while updating address';
    }
  }

  Future<void> deleteAddress(String addressId) async {
    try {
      await _addressCollection.doc(addressId).delete();
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while deleting address';
    }
  }
}
