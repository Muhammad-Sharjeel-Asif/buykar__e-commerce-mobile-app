import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/cupertino.dart';

class BVerticalProductShimmer extends StatelessWidget {
  const BVerticalProductShimmer({super.key, this.itemCount = 16});

  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return BGridLayout(
      itemCount: itemCount,
      widgetCard: (context, index) => const SizedBox(
        width: 180,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image
            BShimmerEffect(width: 180, height: 180),
            SizedBox(height: BSizes.spaceBtwItems),

            /// Text
            BShimmerEffect(width: 160, height: 15),
            SizedBox(height: BSizes.spaceBtwItems / 2),
            BShimmerEffect(width: 110, height: 15),
          ],
        ),
      ),
    );
  }
}
