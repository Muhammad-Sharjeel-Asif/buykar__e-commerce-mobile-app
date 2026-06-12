import 'package:buykar/features/authentication/controllers/forgot_password/forgot_controller.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BForgotScreen extends StatelessWidget {
  const BForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BForgotController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                BText.forgotTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                BText.forgotSubTitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              SizedBox(height: BSizes.spaceBtwSections * 2),

              Form(
                key: controller.forgotKey,
                child: BTextFields(
                  validator: (value) => BValidator.validateEmail(value),
                  controller: controller.emailController,
                  icon: Icon(Iconsax.direct_right),
                  text: BText.loginEmail,
                ),
              ),

              SizedBox(height: BSizes.spaceBtwItems * 2),

              BElevatedButton(
                onPress: controller.sendResetEmail,
                child: Text(BText.forgotSubmitBtn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
