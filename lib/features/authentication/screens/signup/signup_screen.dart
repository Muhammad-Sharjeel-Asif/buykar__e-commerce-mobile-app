import 'package:buykar/features/authentication/controllers/signup/signup_controller.dart';
import 'package:buykar/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/divider.dart';
import 'package:buykar/features/common/widgets/login_signup/social_icons.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BSignupScreen extends StatelessWidget {
  const BSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BSignupController());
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
                BText.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              SizedBox(height: BSizes.spaceBtwSections / 2),

              /// Signup Form Fields
              BSignupForm(),

              SizedBox(height: BSizes.spaceBtwSections / 2),

            // Create account button
              BElevatedButton(
                onPress: controller.signUpUser,
                child: Text(BText.loginCreateBtn),
              ),

              SizedBox(height: BSizes.spaceBtwSections / 2),

              /// Terms and Condition
              BLoginSignupDivider(text: BText.signupDivider),

              SizedBox(height: BSizes.spaceBtwSections),

              /// Social Icons
              BLoginSocialIcons(),
            ],
          ),
        ),
      ),
    );
  }
}
