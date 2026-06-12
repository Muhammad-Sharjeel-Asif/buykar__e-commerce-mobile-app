import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/personalization/controllers/address_controller.dart';
import 'package:buykar/features/personalization/screens/address/widgets/single_address.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BAddressScreen extends StatelessWidget {
  const BAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addrCtrl = BAddressController.instance;

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: Obx(() {
        if (addrCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (addrCtrl.addresses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_off_outlined,
                  size: 60,
                  color: BColors.grey,
                ),
                SizedBox(height: BSizes.spaceBtwItems),
                Text(
                  'No addresses saved yet',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.symmetric(vertical: BSizes.spaceBtwItems),
          separatorBuilder: (_, _) => SizedBox(height: BSizes.spaceBtwItems),
          itemCount: addrCtrl.addresses.length,
          itemBuilder: (_, index) {
            final address = addrCtrl.addresses[index];
            final isSelected = addrCtrl.selectedAddress.value?.id == address.id;

            return BSingleAddress(
              address: address,
              isSelected: isSelected,
              onTap: () async {
                await addrCtrl.selectAddress(address);
                Get.back();
              },
            );
          },
        );
      }),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(BRouteNames.addNewAddressScreen),
        backgroundColor: BColors.primary,
        child: const Icon(Icons.add, size: 24, color: BColors.white),
      ),
    );
  }
}
