import 'package:buykar/features/authentication/models/user_model.dart';
import 'package:buykar/features/common/shimmer/shimmer_effect.dart';
import 'package:buykar/features/common/widgets/appbar/appbar.dart';
import 'package:buykar/features/common/widgets/icons/counter_icon.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BHomeAppbar extends StatelessWidget {
  const BHomeAppbar({
    super.key,
    this.title1,
    this.title2,
    this.showIcon,
    required this.isLoading,
    this.user,
  });

  final bool? showIcon;

  final String? title1;
  final String? title2;
  final RxBool isLoading;
  final Rx<UserModel>? user;

  @override
  Widget build(BuildContext context) {
    return BAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title1 != null)
            Text(
              title1!,
              style: Theme.of(
                context,
              ).textTheme.labelMedium!.apply(color: BColors.grey),
            ),

          Obx(() {
            if (isLoading.value) {
              return BShimmerEffect(width: 80, height: 15);
            }
            return Text(
              user?.value.fullName ?? '',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.apply(color: BColors.white),
            );
          }),
        ],
      ),
      actions: [if (showIcon ?? false) BCounterCartIcon()],
    );
  }
}
