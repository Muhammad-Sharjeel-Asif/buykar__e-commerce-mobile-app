import 'package:buykar/features/personalization/models/cart_item_model.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

Future<bool?> confirmRemove(BuildContext context, BCartItemModel item) {
  bool isDark = BHelperFunctions.isDarkMode(context);
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? BColors.black : BColors.white,
      title: const Text('Remove Item'),
      content: Text('Remove "${item.title}" from your cart?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel', style: TextStyle(color: BColors.primary)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text('Remove', style: TextStyle(color: BColors.error)),
        ),
      ],
    ),
  );
}
