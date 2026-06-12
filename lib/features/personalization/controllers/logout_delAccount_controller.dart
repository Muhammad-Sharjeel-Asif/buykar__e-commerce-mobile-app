import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class BLogoutDelController extends GetxController {
  static BLogoutDelController get instance => Get.find();

  final _authRepo = BAuthenticationRepository.instance;

  Future<void> logoutUser() async {
    BFullScreenLoader.openLoadingDialog('Logging Out...');

    await _authRepo.logOut();

    Get.offAllNamed(BRouteNames.logInScreen);
    BFullScreenLoader.stopLoading();
    BSnackBarHelpers.successSnackBar(title: 'Successfully Logout!');
  }
}
