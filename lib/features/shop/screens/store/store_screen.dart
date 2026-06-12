// lib/features/shop/screens/store/store_screen.dart

import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/common/widgets/appbar/custom_tabbar.dart';
import 'package:buykar/features/common/widgets/brands/brands_card.dart';
import 'package:buykar/features/common/widgets/header_searchbar/header_searchbar.dart';
import 'package:buykar/features/common/widgets/icons/counter_icon.dart';
import 'package:buykar/features/common/widgets/text/section_heading_with_btn.dart';
import 'package:buykar/features/shop/controllers/brand_controller.dart';
import 'package:buykar/features/shop/controllers/category_controller.dart';
import 'package:buykar/features/shop/screens/store/widgets/category_tabs.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/constant/text.dart';
import 'package:buykar/features/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BStoreScreen extends StatelessWidget {
  const BStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catCtrl = BCategoryController.instance;
    final brandCtrl = BBrandController.instance;

    return Obx(() {
      final cats = catCtrl.featuredCategories;
      final brands = brandCtrl.featuredBrands;

      if (cats.isEmpty && catCtrl.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final tabCount = cats.isEmpty ? 1 : cats.length;

      return DefaultTabController(
        length: tabCount,
        child: Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                pinned: true,
                floating: false,
                automaticallyImplyLeading: false,
                title: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: BSizes.defaultSpace,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        BText.storeAppbarHeader,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall!.apply(color: BColors.white),
                      ),
                      BCounterCartIcon(),
                    ],
                  ),
                ),
                expandedHeight: 300,
                flexibleSpace: FlexibleSpaceBar(
                  background: SingleChildScrollView(
                    child: Column(
                      children: [
                        BHeaderSearchbar(
                          height:
                              ((BDeviceHelper.getScreenHeight(context) * 0.4) -
                                  50) /
                              2,
                          containerHeight:
                              ((BDeviceHelper.getScreenHeight(context) * 0.4) -
                                  60) /
                              2,
                          showIcon: false,
                          title2: '',
                        ),
                        SizedBox(height: BSizes.spaceBtwItems),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: BSizes.defaultSpace,
                          ),
                          child: Column(
                            children: [
                              BSectionHeadingWithBtn(
                                text: 'Brands',
                                btnText: 'View All',
                                onPress: () =>
                                    Get.toNamed(BRouteNames.brandScreen),
                              ),
                              SizedBox(
                                height: BSizes.brandCardHeight,
                                child: brands.isEmpty
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : ListView.separated(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemCount: brands.length,
                                        separatorBuilder: (_, _) => SizedBox(
                                          width: BSizes.spaceBtwItems,
                                        ),
                                        itemBuilder: (_, index) {
                                          final brand = brands[index];
                                          return BBrandCard(
                                            brand: brand,
                                            onTap: () => Get.toNamed(
                                              BRouteNames
                                                  .brandOnlyProductScreen,
                                              arguments: brand,
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                bottom: BCustomTabbar(
                  tabs: cats.isEmpty
                      ? [const Tab(child: Text('All'))]
                      : cats.map((c) => Tab(child: Text(c.name))).toList(),
                ),
              ),
            ],
            body: TabBarView(
              children: cats.isEmpty
                  ? [const BCategoryTab(category: null)]
                  : cats.map((c) => BCategoryTab(category: c)).toList(),
            ),
          ),
        ),
      );
    });
  }
}
