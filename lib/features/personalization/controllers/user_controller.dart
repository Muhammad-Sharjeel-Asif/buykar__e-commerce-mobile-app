import 'dart:io';
import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/authentication/models/user_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:dio/dio.dart' as dio;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BUserController extends GetxController {
  static BUserController get instance => Get.find();

  // final _userRepo = Get.put(BUserRepository());
  final _userRepo = Get.find<BUserRepository>();
  // final _authRepo = BAuthenticationRepository.instance;
  final _authRepo = BAuthenticationRepository.instance;

  final reAuthenticateFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxBool isPasswordVisible = false.obs;

  Rx<UserModel> user = UserModel.empty().obs;
  RxBool isProfileLoading = false.obs;

  @override
  void onInit() {
    fetchUserDetails();
    super.onInit();
  }

  Future<void> saveUserRecord(UserCredential userCredential) async {
    try {
      await fetchUserDetails();

      if (user.value.id.isEmpty) {
        final name = UserModel.nameSplit(
          userCredential.user?.displayName ?? '',
        );
        final userName =
            "${userCredential.user!.displayName}${userCredential.user?.phoneNumber?.substring(6)}";

        UserModel userModel = UserModel(
          id: userCredential.user!.uid,
          firstName: name[0],
          lastName: name[1],
          userName: userName,
          email: userCredential.user!.email ?? '',
          phoneNumber: userCredential.user!.phoneNumber ?? '',
          profilePic: userCredential.user!.photoURL ?? '',
        );

        await _userRepo.saveUserRecord(userModel);
      }
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Data not saved!',
        message: 'Something went wrong',
      );
    }
  }

  Future<void> fetchUserDetails() async {
    try {
      isProfileLoading.value = true;
      UserModel user = await _userRepo.fetchUserRecord();
      this.user.value = user; // or this.user(user);
    } catch (e) {
      debugPrint('fetchUserDetails error: $e');
      user(UserModel.empty());
    } finally {
      isProfileLoading.value = false;
    }
  }

  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(BSizes.md),
      title: 'Delete Account',
      middleText: 'Are you sure you want to delete account?',
      confirm: ElevatedButton(
        onPressed: deleteUserAccount,
        style: ElevatedButton.styleFrom(
          backgroundColor: BColors.error,
          side: BorderSide(color: BColors.error),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: BSizes.lg),
          child: Text('Delete'),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: Text('Cancel'),
      ),
    );
  }

  Future<void> deleteUserAccount() async {
    try {
      /// Loader
      BFullScreenLoader.openLoadingDialog('Processing');

      /// Re-authenticate User
      // final authRepo = BAuthenticationRepository.instance;
      final provider = _authRepo.currentUser!.providerData
          .map((e) => e.providerId)
          .first;

      if (provider == 'google.com') {
        await _authRepo.loginWithGoogle();
        await _authRepo.deleteUser();
        BFullScreenLoader.stopLoading();
        Get.offAllNamed(BRouteNames.logInScreen);
      } else if (provider == 'password') {
        BFullScreenLoader.stopLoading();
        Get.toNamed(BRouteNames.reAuthenticateForm);
      }
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong',
        message: e.toString(),
      );
    }
  }

  Future<void> reAuthenticateUser() async {
    try {
      /// Loader
      BFullScreenLoader.openLoadingDialog('Processing...');

      /// Check Internet
      final isInternet = await BNetworkManager.instance.isConnected();
      if (!isInternet) {
        BFullScreenLoader.stopLoading();
        return;
      }

      /// form validation
      if (!reAuthenticateFormKey.currentState!.validate()) return;

      /// Re Authentication with email and password
      await BAuthenticationRepository.instance.reAuthenticateUser(
        emailController.text,
        passwordController.text,
      );

      /// Delete Account
      await BAuthenticationRepository.instance.deleteUser();

      /// Stop loader
      BFullScreenLoader.stopLoading();

      /// Redirect to login screen
      Get.offAllNamed(BRouteNames.logInScreen);
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong',
        message: e.toString(),
      );
    }
  }

  Future<void> updateProfilePicture() async {
    try {
      /// pick image from gallery
      XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxHeight: 512,
        maxWidth: 512,
      );

      if (image == null) return;

      isProfileLoading.value = true;

      /// convert XFile to File
      File file = File(image.path);

      /// delete current profile picture
      if (user.value.publicId.isNotEmpty) {
        await _userRepo.deleteProfilePicture(user.value.publicId);
      }

      /// Upload Profile picture to cloudinary
      dio.Response response = await _userRepo.uploadImage(file);

      if (response.statusCode == 200) {
        /// get data
        final data = response.data;
        final imageUrl = data['secure_url'];
        final publicId = data['public_id'];

        /// update firestore profilepic field
        await _userRepo.updateUserRecord({
          'profilePic': imageUrl,
          'publicId': publicId,
        });

        user.value.profilePic = imageUrl;
        user.value.publicId = publicId;

        user.refresh();

        /// success message
        BSnackBarHelpers.successSnackBar(
          title: 'Congratulation',
          message: 'Profile picture updated successfully',
        );
      } else {
        throw 'Failed to upload Profile picture. Please try again';
      }
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }
  }
}
