import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BAddressesShimmer extends StatelessWidget {
  const BAddressesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) =>
          SizedBox(height: BSizes.spaceBtwItems),
      itemCount: 4,
      itemBuilder: (context, index) =>
          BShimmerEffect(width: double.infinity, height: 150),
    );
  }
}
