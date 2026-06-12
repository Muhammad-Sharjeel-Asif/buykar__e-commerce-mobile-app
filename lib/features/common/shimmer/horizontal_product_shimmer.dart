import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BHorizontalProductShimmer extends StatelessWidget {
  const BHorizontalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: BSizes.spaceBtwSections),
      height: 120,
      child: ListView.separated(
        shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => SizedBox(width: BSizes.spaceBtwItems),
          itemCount: itemCount,
        itemBuilder: (context, index) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            /// Image
            BShimmerEffect(width: 120, height: 120),
            SizedBox(width: BSizes.spaceBtwItems),


            /// Text
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: BSizes.spaceBtwItems),

                    /// Title
                    BShimmerEffect(width: 160, height: 15),
                    SizedBox(height: BSizes.spaceBtwItems / 2),
                    /// Brand
                    BShimmerEffect(width: 110, height: 15)
                  ],

                ),

                Row(
                  children: [
                    BShimmerEffect(width: 40, height: 20),
                    SizedBox(width: BSizes.spaceBtwSections),
                    BShimmerEffect(width: 40, height: 20)
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
