import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BUserProfileEditTile extends StatelessWidget {
  const BUserProfileEditTile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BUserController.instance;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Obx(() {
        if (controller.isProfileLoading.value) {
          return BShimmerEffect(width: 70, height: 10);
        }
        return Text(controller.user.value.fullName);
      }),
      subtitle: Obx(() {
        if (controller.isProfileLoading.value) {
          return BShimmerEffect(width: 70, height: 10);
        }
        return Text(controller.user.value.email);
      }),

      trailing: IconButton(
        // onPressed: () => Get.toNamed(BRouteNames.editProfileScreen),
        onPressed: () => Get.toNamed(BRouteNames.editProfileScreen),
        icon: Icon(Iconsax.edit),
      ),
    );
  }
}
