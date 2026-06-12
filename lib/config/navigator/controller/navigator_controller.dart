import 'package:buykar/features/personalization/screens/profile/profile_screen.dart';
import 'package:buykar/features/shop/screens/home/home_screen.dart';
import 'package:buykar/features/shop/screens/store/store_screen.dart';
import 'package:buykar/features/shop/screens/whishlist/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BAppNavigatorController extends GetxController {
  static BAppNavigatorController get instance => Get.find();

  final RxInt index = 0.obs;

  List<Widget> screens = [
    BHomeScreen(),
    BStoreScreen(),
    BWishListScreen(),
    BProfileScreen(),
  ];
}
