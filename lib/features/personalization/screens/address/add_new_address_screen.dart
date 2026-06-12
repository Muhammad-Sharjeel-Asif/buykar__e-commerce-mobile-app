// lib/features/personalization/screens/address/add_new_address_screen.dart

import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/login_signup/text_fields.dart';
import 'package:buykar/features/personalization/controllers/address_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';
// import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BAddNewAddress extends StatelessWidget {
  const BAddNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BAddressController.instance;

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Add New Address',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Form(
            key: ctrl.addressFormKey,
            child: Column(
              children: [
                SizedBox(height: BSizes.spaceBtwItems),

                BTextFields(
                  icon: const Icon(Iconsax.user),
                  text: BText.homeUserName,
                  controller: ctrl.nameController,
                  validator: (v) =>
                      v!.trim().isEmpty ? 'Name is required' : null,
                ),
                SizedBox(height: BSizes.spaceBtwInputFields),

                BTextFields(
                  icon: const Icon(Iconsax.mobile),
                  text: BText.signupPhone,
                  controller: ctrl.phoneController,
                  validator: (v) =>
                      v!.trim().isEmpty ? 'Phone is required' : null,
                ),
                SizedBox(height: BSizes.spaceBtwInputFields),

                Row(
                  children: [
                    Expanded(
                      child: BTextFields(
                        icon: const Icon(Iconsax.building_31),
                        text: BText.streetAddNewAddress,
                        controller: ctrl.streetController,
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                    SizedBox(width: BSizes.spaceBtwInputFields),
                    Expanded(
                      child: BTextFields(
                        icon: const Icon(Iconsax.code),
                        text: BText.postalAddNewAddress,
                        controller: ctrl.postalController,
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: BSizes.spaceBtwInputFields),

                Row(
                  children: [
                    Expanded(
                      child: BTextFields(
                        icon: const Icon(Iconsax.building),
                        text: BText.cityAddNewAddress,
                        controller: ctrl.cityController,
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                    SizedBox(width: BSizes.spaceBtwInputFields),
                    Expanded(
                      child: BTextFields(
                        icon: const Icon(Iconsax.activity),
                        text: BText.stateAddNewAddress,
                        controller: ctrl.stateController,
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: BSizes.spaceBtwInputFields),

                BTextFields(
                  icon: const Icon(Iconsax.global),
                  text: BText.countryAddNewAddress,
                  controller: ctrl.countryController,
                  validator: (v) =>
                      v!.trim().isEmpty ? 'Country is required' : null,
                ),

                SizedBox(height: BSizes.spaceBtwSections),

                BElevatedButton(
                  onPress: ctrl.addNewAddress,
                  child: const Text('Save'),
                ),

                SizedBox(height: BSizes.spaceBtwSections),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
