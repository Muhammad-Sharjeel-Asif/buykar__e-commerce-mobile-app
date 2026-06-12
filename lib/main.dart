import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/firebase_options.dart';
import 'package:buykar/my_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {

  /// Widgets flutter bindingd
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await dotenv.load(fileName: '.env'); 

  /// Flutter Native Splash
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  /// device orientation
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Get.put(BNetworkManager(), permanent: true);
  Get.put(BAuthenticationRepository());
  // Get.put(BAuthenticationRepository(), permanent: true);

  // BAuthenticationRepository (field)
  // final userRepo = Get.put(BUserRepository(), permanent: true);
  Get.put(BUserController(), permanent: true);

  runApp(const MyApp());
}