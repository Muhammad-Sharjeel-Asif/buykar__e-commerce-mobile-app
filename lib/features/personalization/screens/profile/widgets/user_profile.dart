// lib/features/personalization/screens/profile/widgets/user_profile.dart
import 'package:buykar/features/common/widgets/images/circular_image_container.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BUserProfile extends StatelessWidget {
  const BUserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BUserController.instance;

    return Obx(() {
      final profilePic = controller.user.value.profilePic;
      final bool hasProfilePic = profilePic.isNotEmpty;

      return BCircularImageContainer(
        width: 120,
        height: 120,
        imgUrl: hasProfilePic ? profilePic : BImages.profileImage,
        isNetworkImage: hasProfilePic,
        showBorder: true,
        borderWidth: 5,
        padding: 0,
      );
    });
  }
}
