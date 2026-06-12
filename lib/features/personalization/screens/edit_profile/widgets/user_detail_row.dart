import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BUserDetailRow extends StatelessWidget {
  const BUserDetailRow({
    super.key,
    required this.title,
    required this.info,
    this.icon = Iconsax.arrow_right_34,
    required this.onTap,
  });

  final String title, info;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          child: Text(
            info,
            style: Theme.of(context).textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        IconButton(onPressed: onTap, icon: Icon(icon)),
      ],
    );
  }
}
