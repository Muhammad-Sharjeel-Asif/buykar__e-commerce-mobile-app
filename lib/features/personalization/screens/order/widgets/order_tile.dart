import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/personalization/models/order_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/enums.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BOrderTile extends StatelessWidget {
  const BOrderTile({super.key, required this.order});

  final BOrderModel order;

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);

    return BRoundedContainer(
      showBorder: true,
      backgroundColor: dark ? BColors.dark : BColors.light,
      padding: EdgeInsets.all(BSizes.spaceBtwItems),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Iconsax.ship),
              SizedBox(width: BSizes.spaceBtwItems),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.formattedStatus.toUpperCase(),
                      style: Theme.of(context).textTheme.bodyLarge!.apply(
                        color: _statusColor(order.status),
                        fontWeightDelta: 1,
                      ),
                    ),

                    Text(
                      _formatDate(order.orderDate),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Iconsax.arrow_right_34),
              ),
            ],
          ),

          SizedBox(height: BSizes.spaceBtwItems),

          // Row 2: Order ID + estimated delivery
          Row(
            children: [
              Icon(Iconsax.tag),
              SizedBox(width: BSizes.spaceBtwItems),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Text(
                      '#${order.id}',
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              Icon(Iconsax.calendar),
              SizedBox(width: BSizes.spaceBtwItems),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Est. Delivery',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),

                  Text(
                    _formatDate(order.orderDate.add(const Duration(days: 5))),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _statusColor(BOrderStatus status) {
    switch (status) {
      case BOrderStatus.pending:
        return BColors.primary;
      case BOrderStatus.processing:
        return Colors.orange;
      case BOrderStatus.shipped:
        return Colors.blue;
      case BOrderStatus.delivered:
        return BColors.success;
      case BOrderStatus.cancelled:
        return BColors.error;
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} '
        '${date.year}';
  }
}
