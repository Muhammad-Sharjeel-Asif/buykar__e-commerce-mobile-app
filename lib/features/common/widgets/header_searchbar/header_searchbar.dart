import 'package:buykar/features/common/widgets/searchbar/custom_searchbar.dart';
import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:buykar/features/shop/screens/home/widgets/primary_header.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BHeaderSearchbar extends StatelessWidget {
  const BHeaderSearchbar({
    super.key,
    required this.height,
    required this.containerHeight,
    this.title1,
    required this.title2,
    this.showIcon,
  });

  final bool? showIcon;
  final String? title1;
  final String? title2;
  final double height, containerHeight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: height,
          // height:
        ),

        BPrimaryHeader(
          height: containerHeight,

          // height:
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BHomeAppbar(
                title1: title1,
                showIcon: false,
                title2: title2,
                isLoading: BUserController.instance.isProfileLoading,
              ),
              SizedBox(height: BSizes.spaceBtwSections / 4),

              // BHomeCategory(),
            ],
          ),
        ),

        BSearchBar(),
      ],
    );
  }
}
