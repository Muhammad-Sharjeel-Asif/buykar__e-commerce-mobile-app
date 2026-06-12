import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';

class BGridLayout extends StatelessWidget {
  const BGridLayout({
    super.key,
    this.crossAxisCount = 2,
    required this.itemCount,
    required this.widgetCard,
    this.mainAxisExtent = 290,
  });
  final int itemCount, crossAxisCount;
  final Widget Function(BuildContext, int) widgetCard;
  final double mainAxisExtent;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: BSizes.gridViewSpacing,
        crossAxisSpacing: BSizes.gridViewSpacing,
        // mainAxisExtent: 225,
        mainAxisExtent: mainAxisExtent,
      ),
      itemBuilder: widgetCard,
    );
  }
}
