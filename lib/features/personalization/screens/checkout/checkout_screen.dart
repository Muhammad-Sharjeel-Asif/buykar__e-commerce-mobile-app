import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/cart/cart_item_list.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text_fields/promo_text_field.dart';
import 'package:buykar/features/personalization/controllers/order_controller.dart';
import 'package:buykar/features/personalization/screens/checkout/widgets/address_section.dart';
import 'package:buykar/features/personalization/screens/checkout/widgets/billing_amount.dart';
import 'package:buykar/features/personalization/screens/checkout/widgets/payment_method_sec.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:buykar/features/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BCheckoutScreen extends StatelessWidget {
  const BCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderCtrl = BOrderController.instance;
    final cartCtrl = BCartController.instance;
    bool isDark = BHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: BAppBar(
        isBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: BSizes.spaceBtwItems),
            BCartItemList(
              isAddSubIcon: false,
              physics: const NeverScrollableScrollPhysics(),
            ),

            SizedBox(height: BSizes.spaceBtwSections),

            Padding(
              padding: BPadding.screenPadding,
              child: Column(
                children: [
                  // Promo code
                  BPromoCodeField(),

                  SizedBox(height: BSizes.spaceBtwItems),

                  // Billing summary card
                  BRoundedContainer(
                    backgroundColor: isDark ? BColors.black : BColors.white,
                    showBorder: true,
                    padding: EdgeInsets.all(BSizes.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Billing amounts
                        BBillingAmount(),

                        SizedBox(height: BSizes.spaceBtwItems),
                        const Divider(),
                        SizedBox(height: BSizes.spaceBtwItems),

                        // Payment method
                        BPaymentMethodSection(),

                        SizedBox(height: BSizes.spaceBtwItems),

                        // Delivery address
                        BCheckoutAddressSection(),
                      ],
                    ),
                  ),

                  SizedBox(height: BSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Obx(
        () => Padding(
          padding: BPadding.screenPadding,
          child: BElevatedButton(
            onPress: orderCtrl.isLoading.value
                ? null
                : () {
                    final total = BPricingCalculator.calculateTotalPrice(
                      cartCtrl.totalCartPrice,
                      'default',
                    );
                    orderCtrl.processOrder(total);
                  },
            child: orderCtrl.isLoading.value
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Place Order'),
          ),
        ),
      ),
    );
  }
}
