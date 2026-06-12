import 'package:buykar/features/utils/constant/enums.dart';
import 'package:flutter/material.dart';

class BBrandText extends StatelessWidget {
  const BBrandText({
    super.key,
    required this.title,
    this.color,
    this.maxLines = 1,
    this.brandTextSize = BTextSizes.small,
    this.textAlign = TextAlign.center,
  });

  final String title;
  final Color? color;
  final int? maxLines;
  final TextAlign? textAlign;
  final BTextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: maxLines,
      textAlign: textAlign,
      overflow: TextOverflow.ellipsis,
      style: brandTextSize == BTextSizes.small
          ? Theme.of(context).textTheme.labelMedium!.apply(color: color)
          : brandTextSize == BTextSizes.medium
          ? Theme.of(context).textTheme.bodyLarge!.apply(color: color)
          : brandTextSize == BTextSizes.large
          ? Theme.of(context).textTheme.titleLarge!.apply(color: color)
          : Theme.of(context).textTheme.bodyMedium!.apply(color: color),
    );
  }
}
