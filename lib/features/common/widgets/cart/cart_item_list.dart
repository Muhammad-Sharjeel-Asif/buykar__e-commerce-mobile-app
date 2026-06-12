import 'package:buykar/features/common/widgets/cart/cart_product_widget.dart';
import 'package:buykar/features/common/widgets/cart/remove_from_cart_popup.dart';
import 'package:buykar/features/common/widgets/icons/add_subtract_icon.dart';
import 'package:buykar/features/common/widgets/text/product_price_text.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BCartItemList extends StatelessWidget {
  const BCartItemList({super.key, this.isAddSubIcon = true, this.physics});

  final bool isAddSubIcon;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    final cartCtrl = BCartController.instance;

    return Obx(() {
      if (cartCtrl.cartItems.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Center(child: Text('Your cart is empty!')),
        );
      }

      return ListView.separated(
        physics: physics,
        shrinkWrap: true,
        separatorBuilder: (_, __) => SizedBox(height: BSizes.spaceBtwItems / 4),
        itemCount: cartCtrl.cartItems.length,
        itemBuilder: (context, index) {
          final item = cartCtrl.cartItems[index];
          return Padding(
            padding: EdgeInsets.symmetric(
              vertical: BSizes.sm,
              horizontal: BSizes.defaultSpace,
            ),
            child: Dismissible(
              key: Key(item.productId + (item.variationId ?? '')),
              direction: DismissDirection.endToStart,
              confirmDismiss: (_) => confirmRemove(context, item),
              onDismissed: (_) => cartCtrl.removeFromCart(item),
              background: Container(
                color: BColors.error,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: BSizes.defaultSpace),
                child: Icon(Iconsax.trash, color: BColors.white),
              ),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  BCartProductWidget(item: item),
                  Padding(
                    padding: EdgeInsets.only(
                      left: BSizes.defaultSpace * 2.5,
                      right: BSizes.defaultSpace,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (isAddSubIcon)
                          BAddSubtractIcon(
                            quantity: item.quantity,
                            minus: () => cartCtrl.updateQuantity(
                              item,
                              item.quantity - 1,
                            ),
                            add: () => cartCtrl.updateQuantity(
                              item,
                              item.quantity + 1,
                            ),
                          )
                        else
                          const SizedBox.shrink(),

                        BProductPrice(
                          price: item.totalPrice.toStringAsFixed(2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
