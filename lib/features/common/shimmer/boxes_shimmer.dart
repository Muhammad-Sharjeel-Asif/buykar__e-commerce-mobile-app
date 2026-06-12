import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BBoxesShimmer extends StatelessWidget {
  const BBoxesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            /// Three Products
            Expanded(child: BShimmerEffect(width: 150, height: 110)),
            SizedBox(width: BSizes.spaceBtwItems),
            Expanded(child: BShimmerEffect(width: 150, height: 110)),
            SizedBox(width: BSizes.spaceBtwItems),
            Expanded(child: BShimmerEffect(width: 150, height: 110)),
          ],
        ),
      ],
    );
  }
}
