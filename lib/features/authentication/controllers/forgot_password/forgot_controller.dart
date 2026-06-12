import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BForgotController extends GetxController {
  static BForgotController get instance => Get.find();

  // final _auth = FirebaseAuth.instance;
  final _authRepo = BAuthenticationRepository.instance;
  final networkController = BNetworkManager.instance;
  final TextEditingController emailController = TextEditingController();
  final forgotKey = GlobalKey<FormState>();

  void forgotSubmitBtn() {
    Get.toNamed(BRouteNames.resetScreen);
    return;
  }

  Future<void> sendVerificationEmail() async {
    try {
      /// form validation
      if (!forgotKey.currentState!.validate()) return;

      BFullScreenLoader.openLoadingDialog('Sending the verification email...');

      /// check internet
      final connection = await networkController.isConnected();
      if (!connection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      /// send the email
      await _authRepo.sendResetEmail(emailController.text.trim());

      /// Stop the loader
      BFullScreenLoader.stopLoading();

      // emailController.clear();

      BSnackBarHelpers.successSnackBar(
        title: 'Email sent Successfully!',
        message: 'Please check your junk/spam folder if email not found',
      );

      Get.toNamed(BRouteNames.resetScreen);
    } on FirebaseAuthException catch (e) {
      BFullScreenLoader.stopLoading();
      throw BFirebaseAuthException(e.code).message;
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong',
        message: e.toString(),
      );
    }
  }

  Future<void> sendResetEmail() async {
    try {
      /// form validation
      if (!forgotKey.currentState!.validate()) return;

      BFullScreenLoader.openLoadingDialog('Sending the reset email...');

      /// check internet
      final connection = await networkController.isConnected();
      if (!connection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // if (!forgotKey.currentState!.validate()) return;

      /// send the email
      await _authRepo.sendResetEmail(emailController.text.trim());

      /// Stop the loader
      BFullScreenLoader.stopLoading();

      // emailController.clear();

      BSnackBarHelpers.successSnackBar(
        title: 'Email sent Successfully!',
        message: 'Please check your junk/spam folder if email not found',
      );

      Get.toNamed(BRouteNames.resetScreen);
    } on FirebaseAuthException catch (e) {
      BFullScreenLoader.stopLoading();
      throw BFirebaseAuthException(e.code).message;
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong',
        message: e.toString(),
      );
    }
  }

  Future<void> resendEmailVerification(String email) async {
    try {
      /// check internet
      final connection = await networkController.isConnected();
      if (!connection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      /// send the email
      await _authRepo.sendResetEmail(email);

      /// Stop the loader
      BFullScreenLoader.stopLoading();

      // emailController.clear();

      BSnackBarHelpers.successSnackBar(
        title: 'Email sent Successfully!',
        message: 'Please check your junk/spam folder if email not found',
      );
    } on FirebaseAuthException catch (e) {
      BFullScreenLoader.stopLoading();
      throw BFirebaseAuthException(e.code).message;
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong',
        message: e.toString(),
      );
    }
  }
}
