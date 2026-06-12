import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/cart/cart_item_list.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BCartScreen extends StatelessWidget {
  const BCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCtrl = BCartController.instance;

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          Obx(() {
            if (cartCtrl.cartItems.isEmpty) return const SizedBox.shrink();
            return IconButton(
              icon: Icon(Iconsax.trash, color: BColors.error),
              tooltip: 'Clear cart',
              onPressed: () => _confirmClearCart(context, cartCtrl),
            );
          }),
        ],
      ),

      body: const BCartItemList(),

      bottomNavigationBar: Padding(
        padding: BPadding.screenPadding,
        child: BElevatedButton(
          onPress: () => Get.toNamed(BRouteNames.checkoutScreen),
          child: const Text('Checkout'),
        ),
      ),
    );
  }

  void _confirmClearCart(BuildContext context, BCartController cartCtrl) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear Cart'),
        content: const Text('Remove all items from your cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              cartCtrl.clearCart();
              Navigator.pop(ctx);
            },
            child: Text('Clear', style: TextStyle(color: BColors.error)),
          ),
        ],
      ),
    );
  }
}
