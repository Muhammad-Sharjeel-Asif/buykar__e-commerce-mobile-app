import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/personalization/controllers/change_name_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BChangeNameScreen extends StatelessWidget {
  const BChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BChangeNameController());
    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Change Name',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Form(
            key: controller.changeNameFormKey,
            child: Column(
              children: [
                Text(
                  'Update your name to keep your profile accurate and personalized',
                  style: Theme.of(context).textTheme.labelMedium,
                ),

                SizedBox(height: BSizes.spaceBtwSections),

                BTextFields(
                  icon: Icon(Iconsax.user_edit),
                  text: 'First Name',
                  validator: BValidator.validateEmptyText(
                    'First Name',
                    'First Name can\'t be empty',
                  ),
                  controller: controller.firstNameController,
                ),

                SizedBox(height: BSizes.spaceBtwItems),

                BTextFields(
                  icon: Icon(Iconsax.user_edit),
                  text: 'Last Name',
                  validator: BValidator.validateEmptyText(
                    'First Name',
                    'First Name can\'t be empty',
                  ),
                  controller: controller.lastNameController,
                ),

                SizedBox(height: BSizes.spaceBtwSections),

                BElevatedButton(
                  onPress: controller.updateUserInfo,
                  child: Text("Save"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
