import 'package:flutter/material.dart';

class BLoginSignupDivider extends StatelessWidget {
  final String text;
  const BLoginSignupDivider({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(indent: 60, endIndent: 5, thickness: 0.5)),
        Text(text),
        Expanded(child: Divider(indent: 5, endIndent: 60, thickness: 0.5)),
      ],
    );
  }
}
