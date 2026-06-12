import 'package:buykar/config/navigator/controller/navigator_controller.dart';
import 'package:buykar/data/repository/brand_repository.dart';
import 'package:buykar/data/repository/category_repository.dart';
import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/personalization/controllers/address_controller.dart';
import 'package:buykar/features/personalization/controllers/order_controller.dart';
import 'package:buykar/features/personalization/controllers/payment_method_controller.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/shop/controllers/brand_controller.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/shop/controllers/category_controller.dart';
import 'package:buykar/features/shop/controllers/home_controller.dart';
import 'package:buykar/features/shop/controllers/product_controller.dart';
import 'package:buykar/features/shop/controllers/search_controller.dart';
import 'package:buykar/features/shop/controllers/wishlist_controller.dart';
import 'package:get/get.dart';

class BNavigatorBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BProductRepository(), permanent: true);
    Get.put(BCategoryRepository(), permanent: true);
    Get.put(BBrandRepository(), permanent: true);

    Get.put(BAppNavigatorController(), permanent: true);

    Get.put(BUserController(), permanent: true);
    Get.put(BCartController(), permanent: true);
    Get.put(BWishListController(), permanent: true);
    Get.put(BCategoryController(), permanent: true);
    Get.put(BBrandController(), permanent: true);
    Get.put(BAddressController(), permanent: true);
    Get.put(BProductController(), permanent: true);
    Get.put(HomeController(), permanent: true);

    Get.put(BPaymentMethodController(), permanent: true);

    Get.put(BOrderController(), permanent: true);
    Get.put(BProductSearchController(), permanent: true);
    // Get.put(BCheckOutController(), permanent: true);
  }
}
