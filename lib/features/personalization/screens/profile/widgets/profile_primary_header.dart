import 'package:buykar/features/personalization/screens/profile/widgets/user_profile.dart';
import 'package:buykar/features/shop/screens/home/widgets/primary_header.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BProfilePrimaryHeader extends StatelessWidget {
  const BProfilePrimaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: BSizes.profilePrimaryHeaderHeight + 60),

        BPrimaryHeader(
          height: BSizes.profilePrimaryHeaderHeight,

          child: Container(),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Center(child: BUserProfile()),
        ),
      ],
    );
  }
}
