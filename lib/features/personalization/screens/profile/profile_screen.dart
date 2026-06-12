import 'package:buykar/config/admin_panel/admin_config.dart';
import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/personalization/controllers/logout_delAccount_controller.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/personalization/screens/profile/widgets/profile_primary_header.dart';
import 'package:buykar/features/personalization/screens/profile/widgets/profile_settings.dart';
import 'package:buykar/features/personalization/screens/profile/widgets/user_profile_edit.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BProfileScreen extends StatelessWidget {
  const BProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BLogoutDelController());
    final userCtrl = BUserController.instance;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            BProfilePrimaryHeader(),

            Padding(
              padding: const EdgeInsets.all(BSizes.defaultSpace),
              child: Column(
                children: [
                  BUserProfileEditTile(),

                  BSectionHeadingWithBtn(
                    text: "Account Settings",
                    showBtn: false,
                  ),

                  SizedBox(height: BSizes.spaceBtwItems),

                  BProfileSettings(
                    title: 'My Addresses',
                    subTitle: 'Set shopping delivery addresses',
                    icon: Iconsax.home,
                    onTap: () => Get.toNamed(BRouteNames.addressScreen),
                  ),
                  BProfileSettings(
                    title: 'My Cart',
                    subTitle: 'Add, remove products and move to checkout',
                    icon: Iconsax.shopping_cart,
                    onTap: () => Get.toNamed(BRouteNames.cartScreen),
                  ),
                  BProfileSettings(
                    title: 'My Orders',
                    subTitle: 'In-progress and Completed Orders',
                    icon: Iconsax.bag_tick,
                    onTap: () => Get.toNamed(BRouteNames.orderScreen),
                  ),
                  Obx(() {
                    if (!BAdminConfig.isAdmin(userCtrl.user.value.email)) {
                      return const SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        BProfileSettings(
                          title: 'Product Admin Panel',
                          subTitle: 'Upload products',
                          icon: Iconsax.additem,
                          onTap: () =>
                              Get.toNamed(BRouteNames.adminPanelScreen),
                        ),
                        BProfileSettings(
                          title: 'Brand Category Admin Panel',
                          subTitle: 'Upload brands & categories',
                          icon: Iconsax.category,
                          onTap: () =>
                              Get.toNamed(BRouteNames.brandCategoryAdminScreen),
                        ),
                      ],
                    );
                  }),

                  SizedBox(height: BSizes.spaceBtwSections),

                  SizedBox(
                    width: double.infinity,
                    height: BSizes.appBarHeight,
                    child: OutlinedButton(
                      onPressed: controller.logoutUser,
                      child: Text('Logout'),
                    ),
                  ),

                  SizedBox(height: BSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
