import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/authentication/models/user_model.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class BSignupController extends GetxController {
  static BSignupController get instance => Get.find();

  RxBool isPasswordVisible = false.obs;
  RxBool isPolicyChecked = false.obs;

  final _authRepository = Get.find<BAuthenticationRepository>();
  final userRepository = Get.find<BUserRepository>();
  final networkController = Get.put(BNetworkManager());

  final signUpFormKey = GlobalKey<FormState>();

  /// Controllers
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController password = TextEditingController();

  Future<void> signUpUser() async {
    try {
      // Form Validation
      if (signUpFormKey.currentState == null ||
          !signUpFormKey.currentState!.validate()) {
        return;
      }

      // policies checked
      if (!isPolicyChecked.value) {
        BSnackBarHelpers.warningSnackBar(
          title: 'Accept Privacy Polices',
          message: 'In order to sign up, please accept policies.',
        );
        return;
      }

      // Loading
      BFullScreenLoader.openLoadingDialog(
        'Processing your information. Please wait...',
      );

      // Internet Connection
      bool isInternetConnection = await networkController.isConnected();

      if (!isInternetConnection) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection!');
        return;
      }

      // signup logic
      UserCredential userCredential = await _authRepository.signUpUser(
        email.text.trim(),
        password.text.trim(),
      );

      await _authRepository.sendEmailVerification();

      // safe userName generation
      String phoneSuffix = phoneNumber.text.substring(6);

      String userFirstName = firstName.text.trim();
      String userLastName = lastName.text.trim();
      String generatedUserName = '$userFirstName$userLastName$phoneSuffix';

      // save user model
      UserModel userModel = UserModel(
        id: userCredential.user!.uid,
        firstName: userFirstName,
        lastName: userLastName,
        userName: generatedUserName,
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePic: '',
      );

      // Save user record
      // final userRepository = Get.put(BUserRepository());
      await userRepository.saveUserRecord(userModel);

      // Stop loading screen
      BFullScreenLoader.stopLoading();

      // success message
      BSnackBarHelpers.successSnackBar(
        title: 'Congratulations!',
        message: 'Your account has been created. Verify account to continue.',
      );

      // redirect to verify screen
      Get.toNamed(
        BRouteNames.verifyScreen,
        arguments: {'email': email.text.trim()},
      );
    } catch (e) {
      // Stop loading screen
      BFullScreenLoader.stopLoading();

      // Show error snackbar
      BSnackBarHelpers.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}


      // String cleanPhone = phoneNumber.text.trim();
      // String phoneSuffix = cleanPhone.length >= 6
      //     ? cleanPhone.substring(cleanPhone.length - 6)
      //     : cleanPhone;