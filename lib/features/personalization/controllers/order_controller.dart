import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/data/repository/order_repository.dart';
import 'package:buykar/features/personalization/controllers/address_controller.dart';
import 'package:buykar/features/personalization/controllers/payment_method_controller.dart';
import 'package:buykar/features/personalization/models/cart_item_model.dart';
import 'package:buykar/features/personalization/models/order_model.dart';
import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/utils/constant/enums.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BOrderController extends GetxController {
  static BOrderController get instance => Get.find();

  final RxBool isLoading = false.obs;
  final RxList<BOrderModel> orders = <BOrderModel>[].obs;

  final _orderRepo = Get.put(BOrderRepository(), permanent: true);
  final _cartCtrl = BCartController.instance;
  final _addressCtrl = BAddressController.instance;
  // final _checkoutCtrl = BCheckOutController.instance;
  // final _checkoutCtrl = Get.put(BCheckOutController());

  @override
  void onInit() {
    if (BAuthenticationRepository.instance.currentUser != null) {
      fetchOrders();
    }
    super.onInit();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;
      final orderList = await _orderRepo.getUserOrder();
      orders.assignAll(orderList);
    } catch (e) {
      debugPrint('fetchOrders error: $e');

      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> processOrder(double totalAmount) async {
    try {
      if (_cartCtrl.cartItems.isEmpty) {
        BSnackBarHelpers.warningSnackBar(
          title: 'Cart is Empty',
          message: 'Add products before checking out.',
        );
        return;
      }

      if (_addressCtrl.selectedAddress.value == null) {
        BSnackBarHelpers.warningSnackBar(
          title: 'No Delivery Address',
          message: 'Please add a delivery address first.',
        );
        return;
      }

      isLoading.value = true;
      BFullScreenLoader.openLoadingDialog('Placing your order...');

      final order = BOrderModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: BAuthenticationRepository.instance.currentUser!.uid,
        status: BOrderStatus.pending,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        paymentMethod: BPaymentMethodController.instance.selected.value.label,
        // paymentMethod: 'Card',
        deliveryAddress: _addressCtrl.selectedAddress.value!.formattedAddress,
        items: List<BCartItemModel>.from(_cartCtrl.cartItems),
      );

      await _orderRepo.saveOrder(order);

      _cartCtrl.clearCart();

      orders.insert(0, order);

      BFullScreenLoader.stopLoading();

      Get.offNamed(
        BRouteNames.successEmailScreen,
        arguments: {
          'title': 'Order Placed!',
          'subTitle':
              'Your order has been confirmed\nand will be shipped soon.',
          'imgUrl': BImages.successfulPaymentIcon,
          'btnText': 'Continue Shopping',
          // Take user all the way back to the home tab
          'onPress': () => Get.offAllNamed(BRouteNames.navigatorScreen),
        },
      );
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(
        title: 'Order Failed',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
