import 'package:buykar/features/authentication/controllers/login/login_controller.dart';
import 'package:buykar/features/authentication/screens/login/widgets/login_remember_forgot.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BLoginForm extends StatelessWidget {
  const BLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BLoginController());

    return Form(
      key: controller.loginFormKey,
      child: Column(
        children: [
          /// Email Field
          BTextFields(
            controller: controller.emailController,
            validator: (value) => BValidator.validateEmail(value),
            icon: Icon(Iconsax.direct_right),
            text: BText.loginEmail,
          ),

          SizedBox(height: BSizes.spaceBtwInputFields),

          /// Password Field
          Obx(
            () => BTextFields(
              obscureText: !controller.isPasswordVisible.value,
              controller: controller.passwordController,
              validator: (value) =>
                  BValidator.validateEmptyText('Password', value),
              icon: Icon(Iconsax.password_check),
              text: BText.loginPassword,
              suffixIcon: IconButton(
                onPressed: () => controller.isPasswordVisible.value =
                    !controller.isPasswordVisible.value,
                icon: Icon(
                  controller.isPasswordVisible.value
                      ? Iconsax.eye
                      : Iconsax.eye_slash,
                ),
              ),
            ),
          ),

          SizedBox(height: BSizes.spaceBtwInputFields / 2),

          Obx(
            () => BRememberForgot(
              onPress: controller.isForgot,
              isForgotBtn: true,
              text: BText.loginRemember,
              isChecked: controller.isRememberChecked.value,
              checkBoxOnPress: () => controller.isRememberChecked.value =
                  !controller.isRememberChecked.value,
            ),
          ),

          SizedBox(height: BSizes.spaceBtwSections),

          /// Sign in button
          BElevatedButton(
            onPress: controller.loginUser,
            child: Text(BText.loginSignInBtn),
          ),

          SizedBox(height: BSizes.spaceBtwItems / 2),

          /// create account button
          SizedBox(
            height: BSizes.appBarHeight,
            width: double.infinity,
            child: OutlinedButton(
              onPressed: controller.createAccountBtn,
              child: Text(BText.loginCreateBtn),
            ),
          ),
        ],
      ),
    );
  }
}
