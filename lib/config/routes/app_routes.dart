import 'package:buykar/config/navigator/binding/navigator_binding.dart';
import 'package:buykar/config/navigator/screen/navigator.dart';
import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/admin/screen/brand_category_admin_screen.dart';
import 'package:buykar/features/admin/screen/product_admin_panel_screen.dart';
import 'package:buykar/features/authentication/screens/forgot_password/forgot_screen.dart';
import 'package:buykar/features/authentication/screens/forgot_password/reset_screen.dart';
import 'package:buykar/features/authentication/screens/signup/verify_screen.dart';
import 'package:buykar/features/authentication/screens/login/login_screen.dart';
import 'package:buykar/features/authentication/screens/onboarding/onboarding.dart';
import 'package:buykar/features/authentication/screens/signup/signup_screen.dart';
import 'package:buykar/features/common/screen/success_email_screen.dart';
import 'package:buykar/features/personalization/screens/address/add_new_address_screen.dart';
import 'package:buykar/features/personalization/screens/address/address_screen.dart';
import 'package:buykar/features/personalization/screens/cart/cart_screen.dart';
import 'package:buykar/features/personalization/screens/change_name/change_name_screen.dart';
import 'package:buykar/features/personalization/screens/checkout/checkout_screen.dart';
import 'package:buykar/features/personalization/screens/edit_profile/edit_profile_screen.dart';
import 'package:buykar/features/personalization/screens/edit_profile/widgets/re_authenticate_user_form.dart';
import 'package:buykar/features/personalization/screens/order/order_screen.dart';
import 'package:buykar/features/personalization/screens/profile/profile_screen.dart';
import 'package:buykar/features/shop/screens/all_products/all_products_screen.dart';
import 'package:buykar/features/shop/screens/brands/brand_only_products.dart';
import 'package:buykar/features/shop/screens/brands/brands_screen.dart';
import 'package:buykar/features/shop/screens/product_details/product_details_screen.dart';
import 'package:buykar/features/shop/screens/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BAppRoutes {
  static List<GetPage> pages = [
    GetPage(name: BRouteNames.initialRoute, page: () => const Scaffold(backgroundColor: Colors.white)),
    GetPage(name: BRouteNames.onboardingScreen, page: () => BOnboardingScreen()), 
    GetPage(name: BRouteNames.logInScreen, page: () => BLoginScreen()),
    GetPage(name: BRouteNames.signUpScreen, page: () => const BSignupScreen()),
    GetPage(name: BRouteNames.verifyScreen, page: () => const BVerifyScreen()),
    GetPage(name: BRouteNames.forgotScreen, page: () => const BForgotScreen()),
    GetPage(name: BRouteNames.resetScreen, page: () => const BResetScreen()),
    GetPage(name: BRouteNames.profileScreen, page: () => const BProfileScreen(),),
    GetPage(name: BRouteNames.successEmailScreen, page: () => const BSuccessEmailScreen()),
    GetPage(name: BRouteNames.editProfileScreen, page: () => const BEditProfileScreen(),),
    GetPage(name: BRouteNames.productDetailScreen, page: () => const BProductDetailScreen(),),
    GetPage(name: BRouteNames.addressScreen, page: () => const BAddressScreen(),),
    GetPage(name: BRouteNames.cartScreen, page: () => const BCartScreen(),),
    GetPage(name: BRouteNames.checkoutScreen, page: () => const BCheckoutScreen(),),
    GetPage(name: BRouteNames.addNewAddressScreen, page: () => const BAddNewAddress()),
    GetPage(name: BRouteNames.orderScreen, page: () => const BOrderScreen()),
    GetPage(name: BRouteNames.allProductsScreen, page: () => const BAllProductsScreen()),
    GetPage(name: BRouteNames.brandScreen, page: () => const BBrandsScreen()),
    GetPage(name: BRouteNames.brandOnlyProductScreen, page: () => const BBrandOnlyProduct()),
    GetPage(name: BRouteNames.navigatorScreen, page: () => const BAppNavigator(), binding: BNavigatorBinding()),
    GetPage(name: BRouteNames.reAuthenticateForm, page: () => const BReauthenticateForm()),
    GetPage(name: BRouteNames.searchScreen, page: () => const BSearchScreen()),
    GetPage(name: BRouteNames.adminPanelScreen, page: () => const BProductAdminPanelScreen()),
    GetPage(name: BRouteNames.brandCategoryAdminScreen, page: () => const BBrandCategoryAdminScreen()),
    GetPage(name: BRouteNames.changeNameScreen, page: () => const BChangeNameScreen()),
  ];
}
