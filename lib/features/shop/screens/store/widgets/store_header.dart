import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/icons/counter_icon.dart';
import 'package:buykar/features/common/widgets/searchbar/custom_searchbar.dart';
import 'package:buykar/features/shop/screens/home/widgets/primary_header.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';

class BStoreHeader extends StatelessWidget {
  const BStoreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BPrimaryHeader(
          height: (BDeviceHelper.getScreenHeight(context) * 0.4) / 2,
          child: BAppBar(
            title: Text(
              "Store",
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: BColors.white),
            ),
            actions: [BCounterCartIcon()],
          ),
        ),

        BSearchBar(),
      ],
    );
  }
}
