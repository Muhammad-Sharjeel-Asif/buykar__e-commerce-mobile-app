import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/constant/keys.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class BLoginController extends GetxController {
  static BLoginController get instance => Get.find();

  // final _authRepo = Get.put(BAuthenticationRepository());
  // final _authRepo = BAuthenticationRepository.instance;
  final _authRepo = BAuthenticationRepository.instance;
  // final _userController = Get.put(BUserController());
  final _userController = BUserController.instance;

  final loginFormKey = GlobalKey<FormState>();

  /// observer variables
  final RxBool isPasswordVisible = false.obs;
  final RxBool isRememberChecked = false.obs;

  /// Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final localStorage = GetStorage();
  final networkController = Get.put(BNetworkManager());

  @override
  void onInit() {
    emailController.text = localStorage.read(BKeys.rememberMeEmail) ?? '';
    passwordController.text = localStorage.read(BKeys.rememberMePassword) ?? '';
    super.onInit();
  }

  // login function
  Future<void> loginUser() async {
    try {
      BFullScreenLoader.openLoadingDialog('Signing in...');

      /// Internet Vaidation
      final connection = await networkController.isConnected();
      if (!connection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      if (!loginFormKey.currentState!.validate()) {
        BFullScreenLoader.stopLoading();
        return;
      }

      /// Saving credentials for remember me
      if (isRememberChecked.value) {
        localStorage.write(BKeys.rememberMeEmail, emailController.text.trim());
        localStorage.write(
          BKeys.rememberMePassword,
          passwordController.text.trim(),
        );
      }

      await _authRepo.loginUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      BFullScreenLoader.stopLoading();
      _authRepo.reDirector();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong!',
        message: e.toString(),
      );
    }
  }

  /// Sign in with Google
  Future<void> signInGoogle() async {
    try {
      // Screen loader
      BFullScreenLoader.openLoadingDialog('Logging you in...');

      /// check internet
      final connection = await networkController.isConnected();
      if (!connection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      /// Google Authentication
      UserCredential? userCredential = await _authRepo.loginWithGoogle();

      /// Save user record
      await _userController.saveUserRecord(userCredential);

      /// Stop Loader
      BFullScreenLoader.stopLoading();

      /// Redirect
      _authRepo.reDirector();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong!',
        message: e.toString(),
      );
    }
  }

  /// Sign in with Facebook
  // Option A: Show "coming soon" message
  Future<void> signInFacebook() async {
    BSnackBarHelpers.warningSnackBar(
      title: 'Coming Soon',
      message: 'Facebook login will be available in the next update.',
    );
  }

  /// Navigates to Signup
  void createAccountBtn() => Get.toNamed(BRouteNames.signUpScreen);

  /// Navigate to forgot screen
  void isForgot() => Get.toNamed(BRouteNames.forgotScreen);
}
