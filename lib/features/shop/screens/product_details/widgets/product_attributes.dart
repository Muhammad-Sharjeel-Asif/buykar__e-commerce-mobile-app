import 'package:buykar/features/common/widgets/chips/choice_chip.dart';
import 'package:buykar/features/common/widgets/shapes/rounded_container.dart';
import 'package:buykar/features/common/widgets/text/product_price_text.dart';
import 'package:buykar/features/common/widgets/text/product_title.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/controllers/product_detail_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductAttribute extends StatelessWidget {
  const BProductAttribute({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BProductDetailController.instance;
    final bool dark = BHelperFunctions.isDarkMode(context);
    final attrs = ctrl.product.productAttributes;

    if (attrs == null || attrs.isEmpty) return const SizedBox.shrink();

    return Obx(() {
      final variation = ctrl.selectedVariation.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (variation != null) ...[
            BRoundedContainer(
              padding: EdgeInsets.all(BSizes.sm),
              backgroundColor: dark ? BColors.darkerGrey : BColors.light,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      BSectionHeadingWithBtn(text: 'Variation', showBtn: false),
                      SizedBox(width: BSizes.spaceBtwItems),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Price row: crossed-out original + sale price
                          Row(
                            children: [
                              BProductTitle(title: 'Price '),
                              if (variation.salePrice != null) ...[
                                Text(
                                  '\$${variation.price.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.titleSmall!
                                      .apply(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                ),
                                SizedBox(width: BSizes.spaceBtwItems / 2),
                                BProductPrice(
                                  price: variation.salePrice!.toStringAsFixed(
                                    2,
                                  ),
                                ),
                              ] else
                                BProductPrice(
                                  price: variation.price.toStringAsFixed(2),
                                ),
                            ],
                          ),
                          // Stock row
                          Row(
                            children: [
                              BProductTitle(title: 'Stock '),
                              Text(
                                variation.stock > 0
                                    ? 'In Stock (${variation.stock})'
                                    : 'Out of Stock',
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(
                                      color: variation.stock > 0
                                          ? BColors.success
                                          : BColors.error,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  if (variation.description != null &&
                      variation.description!.isNotEmpty)
                    BProductTitle(title: variation.description!, maxLine: 4),
                ],
              ),
            ),
            SizedBox(height: BSizes.spaceBtwItems),
          ],

          // Chip groups, one per attribute
          ...attrs.map((attribute) {
            return Padding(
              padding: EdgeInsets.only(bottom: BSizes.spaceBtwItems),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BSectionHeadingWithBtn(text: attribute.name, showBtn: false),
                  SizedBox(height: BSizes.spaceBtwItems / 2),
                  Wrap(
                    spacing: BSizes.sm,
                    runSpacing: BSizes.sm,
                    children: (attribute.values ?? []).map((value) {
                      final isSelected =
                          ctrl.selectedAttributes[attribute.name] == value;
                      return BChoiceChip(
                        text: value,
                        selected: isSelected,
                        onSelected: (_) =>
                            ctrl.selectAttribute(attribute.name, value),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          }),
        ],
      );
    });
  }
}
