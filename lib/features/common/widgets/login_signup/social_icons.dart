import 'package:buykar/features/authentication/controllers/login/login_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BLoginSocialIcons extends StatelessWidget {
  const BLoginSocialIcons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BLoginController());

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BSocialIcons(onPress: controller.signInGoogle, icon: BImages.googleICon),
        SizedBox(width: BSizes.spaceBtwItems),
        BSocialIcons(onPress: controller.signInFacebook, icon: BImages.facebookICon),
      ],
    );
  }
}

class BSocialIcons extends StatelessWidget {
  final String icon;
  final VoidCallback onPress;
  const BSocialIcons({super.key, required this.icon, required this.onPress});

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: dark ? BColors.darkGrey : BColors.disabledColor,
        ),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
        onPressed: onPress,
        icon: Image.asset(
          icon,
          height: BSizes.defaultSpace,
          width: BSizes.defaultSpace,
        ),
      ),
    );
  }
}
