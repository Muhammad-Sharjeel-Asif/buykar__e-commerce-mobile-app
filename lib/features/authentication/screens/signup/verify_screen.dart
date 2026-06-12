import 'package:buykar/features/authentication/controllers/forgot_password/verify_controller.dart';
import 'package:buykar/features/authentication/screens/forgot_password/widgets/verify/verify_buttons.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/forgot_password/centered_image.dart';
import 'package:buykar/features/common/widgets/forgot_password/centered_text.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BVerifyScreen extends StatelessWidget {
  const BVerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(BVerifyController());

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: BPadding.screenPadding,
            child: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.close, size: BSizes.iconLg),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            children: [
              BCenteredImage(imgUrl: BImages.mailIllustration),

              BCenteredText(
                title: BText.verifyTitle,
                subTitle: BText.verifySubTitle,
                email: Get.arguments['email'] ?? '',
              ),

              SizedBox(height: BSizes.spaceBtwSections * 2),

              BVerifyButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
