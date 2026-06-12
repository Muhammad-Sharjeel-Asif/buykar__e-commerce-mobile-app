import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BListTileShimmer extends StatelessWidget {
  const BListTileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            /// Brand Logo
            BShimmerEffect(width: 50, height: 50, radius: 50),
            SizedBox(width: BSizes.spaceBtwItems),
            Column(
              children: [
                /// Brand Name
                BShimmerEffect(width: 100, height: 15),
                SizedBox(height: BSizes.spaceBtwItems / 2),

                /// Brand products
                BShimmerEffect(width: 80, height: 12),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
