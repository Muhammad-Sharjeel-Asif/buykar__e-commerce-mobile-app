import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';

class BSectionHeadingWithBtn extends StatelessWidget {
  const BSectionHeadingWithBtn({
    super.key,
    required this.text,
    this.showBtn = true,
    this.btnText = "View All",
    this.onPress,
  });

  final String text, btnText;
  final VoidCallback? onPress;
  final bool showBtn;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.headlineSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showBtn)
          TextButton(
            onPressed: onPress,
            child: Text(
              btnText,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.apply(color: BColors.buttonPrimary),
            ),
          ),
      ],
    );
  }
}
