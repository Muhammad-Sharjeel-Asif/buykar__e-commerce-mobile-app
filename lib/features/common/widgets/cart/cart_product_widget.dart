import 'package:buykar/features/common/widgets/cart/remove_from_cart_popup.dart';
import 'package:buykar/features/common/widgets/images/rounded_image_banner.dart';
import 'package:buykar/features/common/widgets/text/brand_text_verified_icon.dart';
import 'package:buykar/features/common/widgets/text/product_title.dart';
import 'package:buykar/features/personalization/models/cart_item_model.dart';
import 'package:buykar/features/personalization/screens/cart/widgets/cart_metadata.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class BCartProductWidget extends StatelessWidget {
  const BCartProductWidget({super.key, required this.item});

  final BCartItemModel item;

  @override
  Widget build(BuildContext context) {
    final cartCtrl = BCartController.instance;

    final bool dark = BHelperFunctions.isDarkMode(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BRoundedImageBanner(
          height: 67,
          width: 65,
          backgroundColor: dark ? BColors.darkerGrey : BColors.light,
          imageUrl: item.image ?? BImages.productImage31,
          isNetworkImage: item.image != null,
        ),

        SizedBox(width: BSizes.spaceBtwItems),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (item.brandName != null)
                BBrandTextVerifyIcon(title: item.brandName!),
              BProductTitle(title: item.title),

              BCartMetadata(selectedVariation: item.selectedVariation),
            ],
          ),
        ),

        IconButton(
          onPressed: () async {
            final confirmed = await confirmRemove(context, item);
            if (confirmed == true) {
              cartCtrl.removeFromCart(item);
            }
          },
          icon: Icon(Icons.cancel_outlined, size: 28, ),
          tooltip: 'Remove item',
        ),
      ],
    );
  }
}
