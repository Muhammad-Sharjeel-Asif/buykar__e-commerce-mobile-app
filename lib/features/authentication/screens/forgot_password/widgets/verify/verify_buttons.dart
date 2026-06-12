import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/authentication/controllers/forgot_password/verify_controller.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BVerifyButtons extends StatelessWidget {
  const BVerifyButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BVerifyController());

    return Column(
      children: [
        BElevatedButton(
          onPress: () => Get.offAllNamed(BRouteNames.logInScreen),
          child: Text(BText.resetDoneBtn),
        ),

        SizedBox(height: BSizes.spaceBtwItems / 2),

        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: controller.sendEmailVerification,
            child: Text(BText.resetResendBtn),
          ),
        ),
      ],
    );
  }
}
