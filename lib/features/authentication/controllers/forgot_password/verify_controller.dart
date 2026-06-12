import 'dart:async';
import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class BVerifyController extends GetxController {
  static BVerifyController get instance => Get.find();

  final _authRepo = BAuthenticationRepository.instance;
  Timer? _verifyTimer;

  @override
  void onInit() {
    autoRedirectTime();
    super.onInit();
  }

  Future<void> autoRedirectTime() async {
    Timer.periodic(Duration(seconds: 2), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        timer.cancel();

        Get.toNamed(
          BRouteNames.successEmailScreen,
          arguments: {
            'title': BText.successEmailTitle,
            'subTitle': BText.successEmailSubTitle,
            // 'imgUrl': BImages.verifySuccess
            'btnText': "Continue Shopping",
            'onPress': () => Get.offAllNamed(BRouteNames.navigatorScreen),
          },
        );
      }
    });
  }

  Future<void> checkEmailVerified() async {
    try {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user != null && user.emailVerified) {
        Get.toNamed(
          BRouteNames.successEmailScreen,
          arguments: {
            'title': BText.successEmailTitle,
            'subTitle': BText.successEmailSubTitle,
            // 'imgUrl': BImages.verifySuccess
            'btnText': "Continue Shopping",
            'onPress': () => Get.offAllNamed(BRouteNames.navigatorScreen),
          },
        );
      }
    } catch (e) {
      throw e.toString();
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      BFullScreenLoader.openLoadingDialog('Sending Verification Email');

      await _authRepo.sendEmailVerification();

      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.successSnackBar(
        title: 'Email sent successfully!',
        message: 'Please check your inbox or spam folder.',
      );
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Something went wrong!',
        message: e.toString(),
      );
    }
  }

  @override
  void onClose() {
    _verifyTimer?.cancel();
    super.onClose();
  }
}
