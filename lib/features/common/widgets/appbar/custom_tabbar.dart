import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BCustomTabbar extends StatelessWidget implements PreferredSize {
  const BCustomTabbar({super.key, required this.tabs});

  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? BColors.black : BColors.white,
      child: TabBar(
        isScrollable: true,
        unselectedLabelColor: BColors.darkGrey,
        labelColor: dark ? BColors.white : BColors.primary,
        indicatorColor: dark ? BColors.white : BColors.primary,
        tabs: tabs,
      ),
    );
  }

  @override
  Widget get child => throw UnimplementedError();

  @override
  Size get preferredSize => Size.fromHeight(BSizes.appBarHeight);
}
