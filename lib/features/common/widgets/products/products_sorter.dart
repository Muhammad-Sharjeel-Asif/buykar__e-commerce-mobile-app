import 'package:buykar/features/common/layout/vertical_product_grid.dart';
import 'package:buykar/features/common/widgets/products/vertical_products.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BProductSorter extends StatelessWidget {
  const BProductSorter({
    super.key,
    required this.products,
    required this.onSort,
  });

  final List<BProductModel> products;
  final void Function(String sortMethod) onSort;

  @override
  Widget build(BuildContext context) {
    // final productCtrl = BProductController.instance;
    // final productCtrl = Get.put(BProductController());

    return Column(
      children: [
        /// Filter
        DropdownButtonFormField(
          hint: Text('Filter'),
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value) {
            if (value != null) {
              onSort(value);
            }
          },
          items: ['Lowest Price', 'Highest Price'
          // , 'New', 'Old'
          ].map((filter) {
            return DropdownMenuItem(value: filter, child: Text(filter));
          }).toList(),
        ),

        SizedBox(height: BSizes.spaceBtwItems),

        BGridLayout(
          itemCount: products.length,
          widgetCard: (context, index) =>
              BVerticalProduct(product: products[index]),
        ),
      ],
    );
  }
}
