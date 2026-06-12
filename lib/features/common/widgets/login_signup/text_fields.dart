import 'package:flutter/material.dart';

class BTextFields extends StatelessWidget {
  final String text;
  final Widget? icon, suffixIcon;
  final validator;
  final TextEditingController? controller;
  final bool obscureText;

  const BTextFields({
    super.key,
    required this.icon,
    required this.text,
    this.suffixIcon,
    this.validator,
    this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: icon,
        hint: Text(text),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
