import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/shadow/shadow.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BSearchBar extends StatelessWidget {
  const BSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = BHelperFunctions.isDarkMode(context);

    return Positioned(
      bottom: 0,
      right: BSizes.spaceBtwItems * 2,
      left: BSizes.spaceBtwItems * 2,
      child: GestureDetector(
        onTap: () => Get.toNamed(BRouteNames.searchScreen),
        child: AbsorbPointer(
          child: Container(
            height: BSizes.iconXs * 5,
            padding: EdgeInsets.symmetric(horizontal: BSizes.md),
            decoration: BoxDecoration(
              color: isDark ? BColors.black : BColors.white,
              borderRadius: BorderRadius.circular(BSizes.borderRadiusLg),
              boxShadow: BShadow.searchbarShadow,
            ),
            child: Row(
              children: [
                Icon(
                  Iconsax.search_normal,
                  color: isDark ? BColors.grey : BColors.darkGrey,
                ),
                SizedBox(width: BSizes.spaceBtwItems),
                Text(
                  BText.homeSearchText,
                  style: Theme.of(context).textTheme.bodySmall!.apply(
                    color: isDark ? BColors.grey : BColors.darkGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
