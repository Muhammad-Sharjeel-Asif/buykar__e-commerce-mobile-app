import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/personalization/models/address_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BSingleAddress extends StatelessWidget {
  const BSingleAddress({
    super.key,
    required this.address,
    required this.isSelected,
    this.onTap,
  });

  final BAddressModel address;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: BSizes.defaultSpace),
        child: BRoundedContainer(
          borderColor: isSelected
              ? BColors.transparentColor
              : dark
              ? BColors.darkGrey
              : BColors.grey,
          padding: BPadding.screenPadding,
          showBorder: true,
          width: double.infinity,
          backgroundColor: isSelected
              ? BColors.primary.withValues(alpha: 0.5)
              : BColors.transparentColor,
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    address.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: BSizes.spaceBtwItems / 2),
                  Text(
                    address.phoneNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: BSizes.spaceBtwItems / 2),
                  Text(
                    address.formattedAddress,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              if (isSelected)
                Positioned(
                  bottom: 0,
                  top: 0,
                  right: 0,
                  child: Icon(
                    Iconsax.tick_circle5,
                    color: dark ? BColors.black : BColors.buttonPrimary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
