import 'package:buykar/features/utils/constant/text.dart';
import 'package:flutter/material.dart';

class BLoginHeader extends StatelessWidget {
  const BLoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// main heading
        Text(
          BText.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),

         /// sub-heading
        Text(
          BText.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
