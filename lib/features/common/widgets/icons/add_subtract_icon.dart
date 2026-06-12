import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BAddSubtractIcon extends StatelessWidget {
  const BAddSubtractIcon({
    super.key,
    required this.quantity,
    required this.minus,
    required this.add,
  });

  final int quantity;
  final VoidCallback minus, add;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        BRoundedContainer(
          width: 33,
          height: 33,
          backgroundColor: BColors.light,
          child: Center(
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(Iconsax.minus),
              onPressed: minus,
            ),
          ),
        ),
        SizedBox(width: BSizes.spaceBtwItems),

        SizedBox(
          width: 24,
          child: Center(
            child: Text(
              quantity.toString(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ),

        SizedBox(width: BSizes.spaceBtwItems),
        BRoundedContainer(
          width: 33,
          height: 33,
          backgroundColor: BColors.primary,
          child: Center(
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: add,
              icon: Icon(Icons.add),
              color: BColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
