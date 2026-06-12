import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BChangeNameController extends GetxController {
  static BChangeNameController get instance => Get.find();
  final _userController = BUserController.instance;
  final _userRepo = BUserRepository.instance;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  final changeNameFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    initializedNames();
    super.onInit();
  }

  void initializedNames() {
    firstNameController.text = _userController.user.value.firstName;
    lastNameController.text = _userController.user.value.lastName;
  }

  Future<void> updateUserInfo() async {
    try {
      /// Loading screen
      BFullScreenLoader.openLoadingDialog('Updating your information...');

      /// Check Internet Connectivity
      bool internet = await BNetworkManager.instance.isConnected();
      if (!internet) {
        BFullScreenLoader.stopLoading();
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      /// Form Validation
      if (!changeNameFormKey.currentState!.validate()) {
        BFullScreenLoader.stopLoading();
        return;
      }

      /// Update User info from firestore
      await _userRepo.updateUserRecord({
        "firstName": firstNameController.text,
        "lastName": lastNameController.text,
      });

      /// Update user from Rx user
      _userController.user.value.firstName = firstNameController.text.trim();
      _userController.user.value.lastName = lastNameController.text.trim();
      _userController.user.refresh();

      /// Stop loading
      BFullScreenLoader.stopLoading();

      /// Redirect
      Get.offAllNamed(BRouteNames.navigatorScreen);

      /// Success Message
      BSnackBarHelpers.successSnackBar(
        title: 'Congratulations!',
        message: 'Your name has been updated.',
      );
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'User update failed...',
        message: e.toString(),
      );
    }
  }
}
