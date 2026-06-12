import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBillingAmount extends StatelessWidget {
  const BBillingAmount({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCtrl = BCartController.instance;

    return Obx(() {
      final double subTotal = cartCtrl.totalCartPrice;
      const String location = 'default';
      final String shipping = BPricingCalculator.calculateShippingCost(
        subTotal,
        location,
      );
      final String tax = BPricingCalculator.calculateTax(subTotal, location);
      final double orderTotal = BPricingCalculator.calculateTotalPrice(
        subTotal,
        location,
      );

      return Column(
        children: [
          _BillingRow(
            label: 'Subtotal',
            value: subTotal.toStringAsFixed(2),
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          SizedBox(height: BSizes.spaceBtwItems / 2),

          _BillingRow(
            label: 'Shipping Fee',
            value: shipping,
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          SizedBox(height: BSizes.spaceBtwItems / 2),

          _BillingRow(
            label: 'Tax Fee',
            value: tax,
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          _BillingRow(
            label: 'Order Total',
            value: orderTotal.toStringAsFixed(2),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      );
    });
  }
}

class _BillingRow extends StatelessWidget {
  const _BillingRow({
    required this.label,
    required this.value,
    required this.style,
  });

  final String label, value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text('\$$value', style: style),
      ],
    );
  }
}
