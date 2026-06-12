import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class BRememberForgot extends StatelessWidget {
  final bool isForgotBtn, isTermsBtn;
  final bool? isChecked;
  final String text;
  final VoidCallback? onPress, onPrivacyTap, onTermsTap, checkBoxOnPress;

  const 
  BRememberForgot({
    super.key,
    this.isForgotBtn = false,
    this.isTermsBtn = false,
    required this.text,
    this.onPress,
    this.onPrivacyTap,
    this.onTermsTap,
    this.isChecked,
    this.checkBoxOnPress,
  });

  @override
  Widget build(BuildContext context) {
    bool dark = BHelperFunctions.isDarkMode(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: .start,
            children: [
              Checkbox(
                value: isChecked ?? false,
                onChanged: (value) => checkBoxOnPress?.call(),
              ),
          
              // -- Terms & Privacy rich text
              if (isTermsBtn)
                RichText(
                  softWrap: true,
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(text: BText.signupAgree),
                      TextSpan(  
                        text: BText.signupPrivacy,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: dark ? BColors.light : BColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: BText.signupTerms,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: dark ? BColors.light : BColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = onTermsTap,
                      ),
                    ],
                  ),
                )
              else
                Text(text, softWrap: true,overflow: TextOverflow.ellipsis,),
            ],
          ),
        ),

        // -- Forgot password button
        if (isForgotBtn)
          TextButton(onPressed: onPress, child: const Text(BText.loginForgot)),
      ],
    );
  }
}
