import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BPromoCodeField extends StatelessWidget {
  const BPromoCodeField({super.key});

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);

    return BRoundedContainer(
      showBorder: true,
      backgroundColor: BColors.transparentColor,
      padding: EdgeInsets.only(
        left: BSizes.md,
        top: BSizes.sm,
        right: BSizes.sm,
        bottom: BSizes.sm,
      ),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Promo code',
                border: InputBorder.none,
                errorBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
              ),
            ),
          ),

          SizedBox(
            width: 80,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: BColors.grey.withValues(alpha: 0.2),
                backgroundColor: dark
                    ? BColors.white.withValues(alpha: 0.5)
                    : BColors.dark.withValues(alpha: 0.5),
                side: BorderSide(color: BColors.grey.withValues(alpha: 0.1)),
              ),
              child: Text('Apply'),
            ),
          ),
        ],
      ),
    );
  }
}
