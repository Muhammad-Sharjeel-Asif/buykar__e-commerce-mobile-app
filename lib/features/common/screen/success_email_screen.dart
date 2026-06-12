import 'package:buykar/features/common/styles/padding.dart';
import 'package:buykar/features/common/widgets/buttons/elevated_button.dart';
import 'package:buykar/features/common/widgets/forgot_password/centered_image.dart';
import 'package:buykar/features/common/widgets/forgot_password/centered_text.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BSuccessEmailScreen extends StatelessWidget {
  const BSuccessEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    final title = args['title'] ?? '';
    final subTitle = args['subTitle'] ?? '';
    final imgUrl = args['imgUrl'] ?? BImages.verifySuccess;
    final btnText = args['btnText'] ?? 'Continue';
    final onPress = args['onPress'] ?? () {};

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),

      body: SingleChildScrollView(
        child: Padding(
          padding: BPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BCenteredImage(imgUrl: imgUrl, size: 0.4),

              BCenteredText(
                title: title,
                subTitle: subTitle,
                // email: "",
              ),

              SizedBox(height: BSizes.spaceBtwSections * 1.5),

              BElevatedButton(onPress: onPress, child: Text(btnText)),
            ],
          ),
        ),
      ),
    );
  }
}

// class BSuccessEmailScreen extends StatelessWidget {
//   final String title;
//   final String subTitle;
//   final VoidCallback onPress;
//   const BSuccessEmailScreen({
//     super.key,
//     required this.title,
//     required this.subTitle,
//     required this.onPress,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(automaticallyImplyLeading: false),

//       body: SingleChildScrollView(
//         child: Padding(
//           padding: BPadding.screenPadding,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               BCenteredImage(imgUrl: BImages.verifySuccess, size: 0.4),

//               BCenteredText(
//                 title: BText.successEmailTitle,
//                 subTitle: BText.successEmailSubTitle,
//                 email: "",
//               ),

//               SizedBox(height: BSizes.spaceBtwSections * 1.5),

//               BElevatedButton(
//                 onPress: onPress,
//                 child: Text(BText.successEmailContBtn),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
