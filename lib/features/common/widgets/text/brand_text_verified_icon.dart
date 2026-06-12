import 'package:buykar/features/common/widgets/text/brand_text.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/enums.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BBrandTextVerifyIcon extends StatelessWidget {
  const BBrandTextVerifyIcon({
    super.key,
    required this.title,
    this.color,
    this.iconColor = BColors.primary,
    this.maxLines,
    this.textAlign = TextAlign.center,
    this.brandTextSize = BTextSizes.small,
  });

  final String title;
  final Color? color, iconColor;
  final int? maxLines;
  final TextAlign? textAlign;
  final BTextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: BBrandText(
            title: title,
            brandTextSize: brandTextSize,
            color: color,
            maxLines: maxLines,
            textAlign: textAlign,
          ),
        ),
        SizedBox(width: BSizes.spaceBtwItems / 2),
        Icon(Iconsax.verify5, color: iconColor),
      ],
    );
  }
}
