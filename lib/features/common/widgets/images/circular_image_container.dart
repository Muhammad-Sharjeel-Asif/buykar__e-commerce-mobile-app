import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BCircularImageContainer extends StatelessWidget {
  const BCircularImageContainer({
    super.key,
    this.height = 56,
    this.width = 56,
    this.padding = BSizes.sm,
    this.borderWidth = 1.0,
    this.backgroundColor,
    this.borderColor = BColors.primary,
    this.isNetworkImage = false,
    required this.imgUrl,
    this.fit = BoxFit.contain,
    this.showBorder = false,
  });

  final double? height, width;
  final double padding, borderWidth;
  final Color? backgroundColor;
  final Color borderColor;
  final bool isNetworkImage, showBorder;
  final String imgUrl;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    final bool dark = BHelperFunctions.isDarkMode(context);
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor ?? (dark ? BColors.dark : BColors.light),
        borderRadius: BorderRadius.circular(100),
        border: showBorder
            ? Border.all(color: borderColor, width: borderWidth)
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(100),
        child: imgUrl.isEmpty
            ? Icon(Icons.person, color: BColors.grey)
            : Image(
                fit: fit,
                image: isNetworkImage
                    ? NetworkImage(imgUrl) as ImageProvider
                    : AssetImage(imgUrl),
              ),
      ),
    );
  }
}
