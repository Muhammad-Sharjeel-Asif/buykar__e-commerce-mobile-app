import 'package:buykar/features/common/widgets/shapes/circular_container.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BChoiceChip extends StatelessWidget {
  const BChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    required this.onSelected,
  });

  final String text;
  final bool selected;
  final Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    bool isColor = BHelperFunctions.getColor(text) != null;
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: isColor ? SizedBox() : Text(text),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? BColors.white : null),
        shape: isColor ? CircleBorder() : null,
        padding: isColor ? EdgeInsets.zero : null,
        labelPadding: isColor ? EdgeInsets.zero : null,
        avatar: isColor
            ? BCircularContainer(
                width: 50.0,
                height: 50.0,
                color: BHelperFunctions.getColor(text)!,
              )
            : null,
        backgroundColor: isColor ? BHelperFunctions.getColor(text) : null,
      ),
    );
  }
}
