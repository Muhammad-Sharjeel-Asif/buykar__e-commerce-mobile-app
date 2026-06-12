import 'package:buykar/features/personalization/controllers/user_controller.dart';
import 'package:buykar/features/personalization/screens/profile/widgets/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BUserProfileWithEditButton extends StatelessWidget {
  const BUserProfileWithEditButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(child: BUserProfile()),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          top: 0,
          child: IconButton(
            onPressed: () => BUserController.instance.updateProfilePicture(),
            icon: Icon(Iconsax.edit),
          ),
        ),
      ],
    );
  }
}
