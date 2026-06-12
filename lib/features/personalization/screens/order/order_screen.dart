import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/personalization/controllers/order_controller.dart';
import 'package:buykar/features/personalization/screens/order/widgets/order_tile.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BOrderScreen extends StatelessWidget {
  const BOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderCtrl = BOrderController.instance;

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'My Orders',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: Obx(() {
        if (orderCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (orderCtrl.orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined,
                  size: 60,
                  color: BColors.grey,
                ),
                SizedBox(height: BSizes.spaceBtwItems),
                Text(
                  "You haven't placed any orders yet",
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: BPadding.screenPadding,
          child: ListView.separated(
            separatorBuilder: (_, _) => SizedBox(height: BSizes.spaceBtwItems),
            itemCount: orderCtrl.orders.length,
            itemBuilder: (_, index) =>
                BOrderTile(order: orderCtrl.orders[index]),
          ),
        );
      }),
    );
  }
}
