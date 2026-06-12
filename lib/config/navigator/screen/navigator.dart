import 'package:buykar/config/navigator/controller/navigator_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BAppNavigator extends StatelessWidget {
  const BAppNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BAppNavigatorController.instance;

    bool dark = BHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Obx(() => controller.screens[controller.index.value]),

      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          selectedIndex: controller.index.value,
          onDestinationSelected: (index) => controller.index.value = index,
          indicatorColor: dark
              ? BColors.white.withValues(alpha: 0.1)
              : BColors.black.withValues(alpha: 0.1),
          backgroundColor: dark ? BColors.dark : BColors.light,
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(
              icon: Icon(Iconsax.heart),
              label: 'Whishlist',
            ),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
