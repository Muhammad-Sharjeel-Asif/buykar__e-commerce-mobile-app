import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';

class BShadow {
  BShadow._();

  static List<BoxShadow> searchbarShadow = [
    BoxShadow(
      color: BColors.black.withValues(alpha: 0.1),
      spreadRadius: 2,
      blurRadius: 4,
    ),
  ];

  static List<BoxShadow> verticalProductShadow = [
    BoxShadow(
      color: BColors.darkGrey.withValues(alpha: 0.1),
      blurRadius: 50,
      spreadRadius: 7,
      offset: const Offset(0, 2),
    ),
  ];
}
