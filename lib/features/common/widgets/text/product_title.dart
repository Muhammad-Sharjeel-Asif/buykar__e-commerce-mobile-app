import 'package:flutter/material.dart';

class BProductTitle extends StatelessWidget {
  const BProductTitle({
    super.key,
    required this.title,
    this.maxLine = 2,
    this.textAlign,
  });

  final String title;
  final bool isSmall = false;
  final int maxLine;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      overflow: TextOverflow.ellipsis,
      style: isSmall
          ? Theme.of(context).textTheme.labelLarge
          : Theme.of(context).textTheme.titleSmall,
      maxLines: maxLine,
      textAlign: textAlign,
    );
  }
}
