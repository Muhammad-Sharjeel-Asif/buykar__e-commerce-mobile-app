import 'package:buykar/features/authentication/controllers/signup/signup_controller.dart';
import 'package:buykar/features/authentication/screens/login/widgets/login_remember_forgot.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';

class BSignupForm extends StatelessWidget {
  const BSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BSignupController.instance;
    return Form(
      key: controller.signUpFormKey,
      child: Column(
        children: [
          Row(
            children: [
              /// firstname field
              Expanded(
                child: BTextFields(
                  icon: Icon(Icons.person),
                  text: BText.signupFname,
                  validator: (value) =>
                      BValidator.validateEmptyText('First Name', value),
                  controller: controller.firstName,
                ),
              ),

              SizedBox(width: BSizes.spaceBtwInputFields),

              /// lastname field
              Expanded(
                child: BTextFields(
                  icon: Icon(Icons.person),
                  text: BText.signupLname,
                  validator: (value) =>
                      BValidator.validateEmptyText('Last Name', value),
                  controller: controller.lastName,
                ),
              ),
            ],
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          /// email field
          BTextFields(
            icon: Icon(Iconsax.direct_right),
            text: BText.loginEmail,
            validator: (value) => BValidator.validateEmail(value),
            controller: controller.email,
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          /// phone number field
          BTextFields(
            icon: Icon(Iconsax.call),
            text: BText.signupPhone,
            validator: (value) => BValidator.validatePhoneNumber(value),
            controller: controller.phoneNumber,
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          /// password field
          Obx(
            () => BTextFields(
              icon: IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.password_check),
              ),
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
              validator: (value) => BValidator.validatePassword(value),
              controller: controller.password,
              obscureText: !controller.isPasswordVisible.value,
            ),
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          ///
          Obx(
            () => BRememberForgot(
              isForgotBtn: false,
              isTermsBtn: true,
              text: '',
              isChecked: controller.isPolicyChecked.value,
              checkBoxOnPress: () => controller.isPolicyChecked.value =
                  !controller.isPolicyChecked.value,
            ),
          ),
        ],
      ),
    );
  }
}
