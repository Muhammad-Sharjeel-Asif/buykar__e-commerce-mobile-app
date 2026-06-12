import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BReauthenticateForm extends StatelessWidget {
  const BReauthenticateForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BUserController.instance;
    // final controller = Get.put(BUserController());

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Re-Authenticate User',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Form(
            key: controller.reAuthenticateFormKey,
            child: Column(
              children: [
                /// Email
                BTextFields(
                  controller: controller.emailController,
                  validator: BValidator.validateEmail,
                  icon: Icon(Iconsax.direct_right),
                  text: BText.loginEmail,
                ),

                SizedBox(height: BSizes.spaceBtwInputFields),

                /// Password
                Obx(
                  () => BTextFields(
                    obscureText: !controller.isPasswordVisible.value,
                    controller: controller.passwordController,
                    validator: (value) =>
                        BValidator.validateEmptyText('Password', value),
                    icon: Icon(Iconsax.password_check),
                    text: BText.loginPassword,
                    suffixIcon: IconButton(
                      onPressed: () => controller.isPasswordVisible.toggle(),
                      icon: Icon(
                        controller.isPasswordVisible.value
                            ? Iconsax.eye
                            : Iconsax.eye_slash,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: BSizes.spaceBtwSections),

                /// Verify Button
                BElevatedButton(
                  onPress: controller.reAuthenticateUser,
                  child: Text('Verify'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
