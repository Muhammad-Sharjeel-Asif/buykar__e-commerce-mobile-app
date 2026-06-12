import 'package:flutter_dotenv/flutter_dotenv.dart';

class BKeys {
  BKeys._();

//  Firebase collection/doc 
  static const String userCollection = 'User';
  static const String productCollection = 'Products';
  static const String categoryCollection = 'Categories';
  static const String brandCollection = 'Brands';
  static const String orderCollection = 'Orders';
  static const String addressCollection = 'Addresses';


  static const String rememberMeEmail = 'rememberMeEmail';
  static const String rememberMePassword = 'rememberMePassword';

  // Cloudinary Vaiables
  static String get cloudName        => dotenv.env['CLOUDINARY_CLOUD_NAME']    ?? '';
  static String get uploadPreset     => dotenv.env['CLOUDINARY_UPLOAD_PRESET'] ?? '';
  static String get profileFolder    => dotenv.env['CLOUDINARY_PROFILE_FOLDER'] ?? '';
  static String get apiKey           => dotenv.env['CLOUDINARY_API_KEY']       ?? '';
  static String get apiSecret        => dotenv.env['CLOUDINARY_API_SECRET']    ?? '';

}
