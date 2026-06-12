import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/personalization/controllers/address_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BCheckoutAddressSection extends StatelessWidget {
  const BCheckoutAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final addrCtrl = BAddressController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BSectionHeadingWithBtn(
          text: 'Shipping Address',
          btnText: 'Change',
          onPress: () => Get.toNamed(BRouteNames.addressScreen),
        ),
        SizedBox(height: BSizes.spaceBtwItems / 2),

        Obx(() {
          final address = addrCtrl.selectedAddress.value;

          if (address == null) {
            return GestureDetector(
              onTap: () => Get.toNamed(BRouteNames.addNewAddressScreen),
              child: Row(
                children: [
                  Icon(Icons.add, color: BColors.primary, size: BSizes.iconSm),
                  SizedBox(width: BSizes.spaceBtwItems / 2),
                  Text(
                    'Add a delivery address',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: BColors.primary),
                  ),
                ],
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(address.name, style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: BSizes.spaceBtwItems / 2),
              Row(
                children: [
                  Icon(
                    Icons.phone,
                    color: BColors.darkGrey,
                    size: BSizes.iconSm,
                  ),
                  SizedBox(width: BSizes.spaceBtwItems / 2),
                  Text(address.phoneNumber),
                ],
              ),
              SizedBox(height: BSizes.spaceBtwItems / 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_history,
                    color: BColors.darkGrey,
                    size: BSizes.iconSm,
                  ),
                  SizedBox(width: BSizes.spaceBtwItems / 2),
                  Expanded(
                    child: Text(address.formattedAddress, softWrap: true),
                  ),
                ],
              ),
            ],
          );
        }),
      ],
    );
  }
}
