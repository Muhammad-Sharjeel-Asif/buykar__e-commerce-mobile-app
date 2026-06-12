import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BBrandsShimmer extends StatelessWidget {
  const BBrandsShimmer({super.key,this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(width: BSizes.spaceBtwItems),
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemCount: itemCount,
      itemBuilder: (context, index) => BShimmerEffect(width: BSizes.brandCardWidth, height: BSizes.brandCardHeight),
    );
  }
}
