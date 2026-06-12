import 'package:buykar/features/common/widgets/shapes/circular_container.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BVerticalImageText extends StatelessWidget {
  const BVerticalImageText({
    super.key,
    required this.text,
    this.textColor = BColors.white,
    required this.image,
    this.backgroundColor,
    required this.onTap,
  });

  final String text;
  final Color textColor;
  final String image;
  final Color? backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    bool dark = BHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            BText.homeProductCategory,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: textColor),
          ),
          SizedBox(height: BSizes.spaceBtwItems),
          SizedBox(
            height: 80,
            child: ListView.separated(
              separatorBuilder: (context, index) =>
                  SizedBox(width: BSizes.spaceBtwItems),
              itemCount: 5,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Column(
                children: [
                  BCircularContainer(
                    padding: EdgeInsets.all(BSizes.sm),
                    width: 56,
                    height: 56,
                    color:
                        backgroundColor ??
                        (dark ? BColors.black : BColors.white),
                    child: Image(image: AssetImage(image), fit: BoxFit.cover),
                  ),
                  SizedBox(height: BSizes.spaceBtwItems / 2),

                  Text(
                    text,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium!.apply(color: BColors.white),
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
