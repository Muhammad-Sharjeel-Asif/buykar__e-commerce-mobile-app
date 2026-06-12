import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/authentication/controllers/forgot_password/forgot_controller.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BResetButtons extends StatelessWidget {
  const BResetButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BForgotController.instance;
    final email = Get.arguments as String? ?? '';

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
            onPressed: () => controller.resendEmailVerification(email),
            child: Text(BText.resetResendBtn),
          ),
        ),
      ],
    );
  }
}
