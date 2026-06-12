import 'dart:convert';
import 'dart:io';
import 'package:buykar/features/authentication/models/user_model.dart';
import 'package:buykar/features/utils/constant/apis.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/format_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class BUserRepository extends GetxController {
  static BUserRepository get instance => Get.find();

  // final _authRepo = Get.find<BAuthenticationRepository>();
  // final _authRepo = Get.put(BAuthenticationRepository());

  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  Rx<UserModel> user = UserModel.empty().obs;

  final _db = FirebaseFirestore.instance;

  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db
          .collection(BKeys.userCollection)
          .doc(user.id)
          .set(user.toJSON());
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw BFormatException();
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  Future<UserModel> fetchUserRecord() async {
    try {
      if (uid == null || uid!.isEmpty) {
        debugPrint('fetchUserRecord: currentUserId is null');
        return UserModel.empty();
      }

      final documentSnapshot = await _db
          .collection(BKeys.userCollection)
          .doc(uid)
          .get();

      if (documentSnapshot.exists) {
        UserModel user = UserModel.fromSnapshot(documentSnapshot);
        return user;
      }

      return UserModel.empty();
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw BFormatException();
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  Future<void> updateUserRecord(Map<String, dynamic> data) async {
    try {
      await _db.collection(BKeys.userCollection).doc(uid).update(data);
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw BFormatException();
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  Future<void> deleteUserRecord(String id) async {
    try {
      await _db.collection(BKeys.userCollection).doc(id).delete();
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw BFormatException();
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  Future<dio.Response> uploadImage(File image) async {
    try {
      String api = BAPIKeys.uploadApi(BKeys.cloudName);

      dio.FormData formData = dio.FormData.fromMap({
        'upload_preset': BKeys.uploadPreset,
        'folder': BKeys.profileFolder,
        'file': await dio.MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      });

      dio.Response response = await dio.Dio().post(api, data: formData);

      return response;
    } catch (e) {
      throw 'Picture Upload failed! Please try again';
    }
  }

  Future<dio.Response> deleteProfilePicture(String publicId) async {
    try {
      String api = BAPIKeys.deleteApi(BKeys.cloudName);

      final int timeStamp = (DateTime.now().millisecondsSinceEpoch / 1000)
          .round();

      String signatureBase =
          'public_id=$publicId&timestamp=$timeStamp${BKeys.apiSecret}';

      String signature = sha1.convert(utf8.encode(signatureBase)).toString();

      final formData = dio.FormData.fromMap({
        'public_id': publicId,
        'api_key': BKeys.apiKey,
        'timestamp': timeStamp,
        'signature': signature,
      });

      dio.Response response = await dio.Dio().post(api, data: formData);
      return response;
    } catch (e) {
      throw 'Something went wrong!';
    }
  }
}
