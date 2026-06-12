import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/user/user_repository.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:buykar/features/utils/exceptions/firebase_exceptions.dart';
import 'package:buykar/features/utils/exceptions/format_exceptions.dart';
import 'package:buykar/features/utils/exceptions/platform_exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class BAuthenticationRepository extends GetxController {
  static BAuthenticationRepository get instance => Get.find();

  late final localStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  final userRepo = Get.put(BUserRepository());

  // GET CURRENT USER
  User? get currentUser => _auth.currentUser;

  @override
  void onReady() {
    FlutterNativeSplash.remove();
    reDirector();
  }

  void reDirector() async {
    final user = _auth.currentUser;

    if (user != null) {
      await user.reload();
      await user.getIdToken(
        true,
      );
      final refreshedUser = _auth.currentUser;

      if (refreshedUser!.emailVerified) {
        Get.offAndToNamed(BRouteNames.navigatorScreen);
        BUserController.instance.fetchUserDetails();
        return;
      } else {
        Get.offAllNamed(
          BRouteNames.verifyScreen,
          arguments: {'email': refreshedUser.email ?? ''},
        );
        return;
      }
    }

    // No user logged in
    localStorage.writeIfNull('isFirstTime', true);
    localStorage.read('isFirstTime') != true
        ? Get.toNamed(BRouteNames.logInScreen)
        : Get.toNamed(BRouteNames.onboardingScreen);
  }

  /// Signup
  Future<UserCredential> signUpUser(String email, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (e) {
      throw BFormatException(e.message);
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  // LOGIN
  Future<UserCredential> loginUser(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  // LOGOUT
  Future<void> logOut() async {
    try {
      await _auth.signOut();
      await GoogleSignIn().signOut();
      Get.offAllNamed(BRouteNames.logInScreen); // clears nav stack
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on FormatException catch (e) {
      throw BFormatException(e.message);
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  /// DELETE USER ACCOUNT
  Future<void> deleteUser() async {
    try {
      await BUserRepository.instance.deleteUserRecord(currentUser!.uid);

      /// delete profile picture
      final publicId = BUserController.instance.user.value.publicId;
      if (publicId.isNotEmpty) {
        BUserRepository.instance.deleteProfilePicture(publicId);
        BUserController.instance;
      }

      /// delete acount
      await _auth.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      debugPrint(e.toString());
      throw 'Something went wrong\n${e.toString()}';
    }
  }

  // SEND EMAIL VERIFICATION
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  /// FORGOT PASSWORD
  Future<void> sendResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  /// FORGOT PASSWORD
  Future<void> reAuthenticateUser(String email, String password) async {
    try {
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      await currentUser?.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong';
    }
  }

  // LOGIN WITH GOOGLE
  Future<UserCredential> loginWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleAccount = await GoogleSignIn().signIn();

      if (googleAccount == null) {
        throw 'Google sign-in was cancelled'; // user dismissed popup
      }
      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleAccount.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw BFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw BFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw BPlatformException(e.code).message;
    } catch (e) {
      debugPrint(e.toString());
      throw 'Something went wrong\n${e.toString()}';
    }
  }

  // CHECK IF EMAIL IS VERIFIED
  // Future<bool> isEmailVerified() async {
  //   await _auth.currentUser?.reload();
  //   return _auth.currentUser?.emailVerified ?? false;
  // }
  // bool get isEmailVerified => _auth.currentUser?.emailVerified ?? false;

  // GET CURRENT USER UID
  // String? get currentUserId => _auth.currentUser?.uid;
}
