import 'package:flutter/material.dart';

class BProfileSettings extends StatelessWidget {
  const BProfileSettings({
    super.key,
    required this.title,
    required this.subTitle,
    required this.onTap,
    this.icon,
  });

  final String title, subTitle;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
        subtitle: Text(subTitle, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
