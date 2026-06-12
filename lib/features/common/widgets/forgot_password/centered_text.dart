import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BCenteredText extends StatelessWidget {
  final String title;
  final String? email;
  final String subTitle;
  const BCenteredText({
    super.key,
    required this.title,
    this.email,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),

        SizedBox(height: BSizes.spaceBtwItems / 2),

        if (email != null)
          Text(email!, style: Theme.of(context).textTheme.bodyMedium),
        SizedBox(height: BSizes.spaceBtwItems / 2),

        Text(
          subTitle,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
