import 'package:buykar/features/common/widgets/brands/brands_card.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBrandShowCase extends StatelessWidget {
  const BBrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final BBrandModel brand = Get.arguments as BBrandModel;
    bool dark = BHelperFunctions.isDarkMode(context);

    return BRoundedContainer(
      backgroundColor: Colors.transparent,
      showBorder: true,
      borderColor: BColors.darkGrey,
      padding: EdgeInsets.all(BSizes.md),
      margin: EdgeInsets.only(bottom: BSizes.spaceBtwItems),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BBrandCard(showBorder: false, brand: brand),

          Row(
            children: images
                .map((image) => brandImageBuilder(dark, image))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget brandImageBuilder(bool dark, String imgUrl) {
    return Expanded(
      child: BRoundedContainer(
        margin: EdgeInsets.only(right: BSizes.md),
        padding: EdgeInsets.all(BSizes.md),
        height: 100,
        backgroundColor: dark ? BColors.dark : BColors.lightGrey,
        child: imgUrl.startsWith('http')
            ? Image.network(
                imgUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    Icon(Icons.broken_image_outlined, color: Colors.grey),
              )
            : Image.asset(imgUrl, fit: BoxFit.contain),
      ),
    );
  }
}
