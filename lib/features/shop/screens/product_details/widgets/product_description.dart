import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/controllers/product_detail_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductDetailDescription extends StatelessWidget {
  const BProductDetailDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = BProductDetailController.instance;
    final bool dark = BHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BSectionHeadingWithBtn(text: 'Description', showBtn: false),

        Obx(() {
          final description = ctrl.currentDescription;
          return ExpandableNotifier(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expandable(
                  collapsed: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      ExpandableButton(
                        child: Text(
                          'Read More',
                          style: TextStyle(
                            color: dark ? BColors.white : BColors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  expanded: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      ExpandableButton(
                        child: Text(
                          'Show Less',
                          style: TextStyle(
                            color: dark ? BColors.white : BColors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}