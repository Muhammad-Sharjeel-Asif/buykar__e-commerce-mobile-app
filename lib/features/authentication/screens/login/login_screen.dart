import 'package:buykar/features/common/widgets/login_signup/divider.dart';
import 'package:buykar/features/authentication/screens/login/widgets/login_form.dart';
import 'package:buykar/features/authentication/screens/login/widgets/login_header.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/login_signup/social_icons.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';

class BLoginScreen extends StatelessWidget {
  const BLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// heading
              BLoginHeader(),

              SizedBox(height: BSizes.spaceBtwSections),

              BLoginForm(),

              SizedBox(height: BSizes.spaceBtwSections),
              BLoginSignupDivider(text: BText.loginDivider),

              SizedBox(height: BSizes.spaceBtwSections),
              BLoginSocialIcons(),
            ],
          ),
        ),
      ),
    );
  }
}
