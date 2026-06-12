import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/personalization/screens/edit_profile/widgets/user_detail_row.dart';
import 'package:buykar/features/personalization/screens/edit_profile/widgets/user_profile_with_edit_button.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BEditProfileScreen extends StatelessWidget {
  const BEditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BUserController.instance;
    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Edit Profile',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            children: [
              BUserProfileWithEditButton(),

              SizedBox(height: BSizes.spaceBtwSections),
              Divider(),

              SizedBox(height: BSizes.spaceBtwSections),

              BSectionHeadingWithBtn(text: "Account Settings", showBtn: false),

              SizedBox(height: BSizes.spaceBtwSections / 4),

              Obx(
                () => BUserDetailRow(
                  title: 'Name',
                  info: controller.user.value.fullName,
                  onTap: () => Get.toNamed(BRouteNames.changeNameScreen),
                ),
              ),
              Obx(
                () => BUserDetailRow(
                  title: 'Username',
                  info: controller.user.value.userName,
                  onTap: () {},
                ),
              ),

              SizedBox(height: BSizes.spaceBtwSections / 2),
              Divider(),

              SizedBox(height: BSizes.spaceBtwSections / 2),

              BSectionHeadingWithBtn(text: "Profile Settings", showBtn: false),

              SizedBox(height: BSizes.spaceBtwSections / 4),

              Obx(
                () => BUserDetailRow(
                  title: 'User ID',
                  info: controller.user.value.id,
                  icon: Iconsax.copy,
                  onTap: () {},
                ),
              ),

              Obx(
                () => BUserDetailRow(
                  title: 'Email',
                  info: controller.user.value.email,
                  onTap: () {},
                ),
              ),

              Obx(
                () => BUserDetailRow(
                  title: 'Phone Number',
                  info: '+92 ${controller.user.value.phoneNumber}',
                  onTap: () {},
                ),
              ),

              BUserDetailRow(title: 'Gender', info: 'Male', onTap: () {}),

              SizedBox(height: BSizes.spaceBtwSections / 2),
              Divider(),
              SizedBox(height: BSizes.spaceBtwSections / 2),

              TextButton(
                onPressed: controller.deleteUserAccount,
                child: Text(
                  'Close Account',
                  style: TextStyle(color: BColors.error),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
