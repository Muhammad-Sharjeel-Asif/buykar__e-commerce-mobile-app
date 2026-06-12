import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BCategoryShimmer extends StatelessWidget {
  const BCategoryShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: itemCount,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) =>
            const SizedBox(width: BSizes.spaceBtwItems),
        itemBuilder: (context, index) {
          return const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              BShimmerEffect(width: 55, height: 55, radius: 55),
              SizedBox(height: BSizes.spaceBtwItems / 2),

              /// Text
              BShimmerEffect(width: 55, height: 8),
            ],
          );
        },
      ),
    );
  }
}
