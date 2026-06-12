import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BAppBar({
    super.key,
    this.title,
    this.actions,
    this.isBackArrow = false,
    this.leadingIcon,
    this.leadingOnPress,
  });

  final Widget? title;
  final List<Widget>? actions;
  final bool isBackArrow;
  final IconData? leadingIcon;
  final VoidCallback? leadingOnPress;

  @override
  Widget build(BuildContext context) {
    bool isDark = BHelperFunctions.isDarkMode(context);
    return Padding(
      padding: !isBackArrow
          ? EdgeInsetsGeometry.symmetric(horizontal: BSizes.defaultSpace)
          : EdgeInsetsGeometry.zero,
      child: AppBar(
        titleSpacing: BSizes.md,
        automaticallyImplyLeading: false,
        leading: isBackArrow
            ? IconButton(
                icon: Icon(
                  Iconsax.arrow_left,
                  color: isDark ? BColors.white : BColors.black,
                ),
                onPressed: () => Get.back(),
              )
            : leadingIcon != null
            ? IconButton(icon: Icon(leadingIcon), onPressed: leadingOnPress)
            : null,
        title: title,
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(BDeviceHelper.getAppBarHeight());
}
