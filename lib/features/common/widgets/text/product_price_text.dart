import 'package:flutter/material.dart';

class BProductPrice extends StatelessWidget {
  const BProductPrice({
    super.key,
    this.currency = '\$',
    required this.price,
    this.maxLines = 1,
    this.isLarge = false,
    this.isLineThrough = false,
  });

  final String currency, price;
  final int maxLines;
  final bool isLarge;
  final bool isLineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currency + price,
      style: isLarge
          ? Theme.of(context).textTheme.headlineMedium!.apply(
              decoration: isLineThrough ? TextDecoration.lineThrough : null,
            )
          : Theme.of(context).textTheme.titleLarge!.apply(
              decoration: isLineThrough ? TextDecoration.lineThrough : null,
            ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }
}
