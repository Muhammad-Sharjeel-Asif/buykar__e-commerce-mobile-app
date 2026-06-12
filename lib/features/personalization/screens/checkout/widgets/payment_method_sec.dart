import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/personalization/controllers/payment_method_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BPaymentMethodSection extends StatelessWidget {
  const BPaymentMethodSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BPaymentMethodController.instance;

    return Column(
      children: [
        BSectionHeadingWithBtn(
          text: 'Payment Method',
          btnText: 'Change',
          onPress: () => _showPaymentSheet(context, ctrl),
        ),
        SizedBox(height: BSizes.spaceBtwItems / 4),

        Obx(
          () => _IconWithText(
            text: ctrl.selected.value.label,
            image: ctrl.selected.value.image,
          ),
        ),
      ],
    );
  }

  void _showPaymentSheet(BuildContext context, BPaymentMethodController ctrl) {
    showModalBottomSheet(
      showDragHandle: true,
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: BSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Payment Method',
              style: Theme.of(sheetContext).textTheme.headlineSmall,
            ),

            Padding(
              padding: const EdgeInsets.all(BSizes.defaultSpace),
              child: Obx(
                () => Column(
                  spacing: BSizes.spaceBtwSections,
                  children: ctrl.methods.map((method) {
                    final isSelected = ctrl.selected.value.id == method.id;
                    return GestureDetector(
                      onTap: () {
                        ctrl.selectMethod(method);
                        Navigator.pop(sheetContext);
                      },
                      child: _IconWithText(
                        text: method.label,
                        image: method.image,
                        isSelected: isSelected,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            SizedBox(height: BSizes.spaceBtwSections),
          ],
        ),
      ),
    );
  }
}

class _IconWithText extends StatelessWidget {
  const _IconWithText({
    required this.text,
    required this.image,
    this.isSelected = false,
  });

  final String text, image;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    bool isDark = BHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        BRoundedContainer(
          backgroundColor: isDark ? BColors.black : BColors.white,
          width: 60,
          height: 35,
          padding: EdgeInsets.all(BSizes.sm),
          showBorder: isSelected,
          borderColor: BColors.primary,
          child: Image(image: AssetImage(image)),
        ),
        SizedBox(width: BSizes.spaceBtwItems / 2),
        Text(text, style: Theme.of(context).textTheme.bodyLarge),

        if (isSelected) ...[
          const Spacer(),
          Icon(Icons.check_circle, color: BColors.primary, size: BSizes.iconMd),
        ],
      ],
    );
  }
}
