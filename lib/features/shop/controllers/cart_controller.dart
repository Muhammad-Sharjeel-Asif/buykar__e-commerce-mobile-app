// Cart is stored in GetStorage (local device) for instant updates.
// The cart is serialized as JSON on every change.

import 'dart:convert';

import 'package:buykar/features/personalization/models/cart_item_model.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/shop/models/product_variation_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class BCartController extends GetxController {
  static BCartController get instance => Get.find();

  final _storage = GetStorage();
  static const _cartKey = 'cart_items';

  final RxList<BCartItemModel> cartItems = <BCartItemModel>[].obs;

  int get totalCartItems =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalCartPrice =>
      cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  @override
  void onInit() {
    _loadCart();
    super.onInit();
  }

  // Add a product to cart. If same product+variation exists, increments quantity.
  void addToCart(
    BProductModel product, {
    BProductVariationModel? variation,
    int quantity = 1,
  }) {
    if (variation != null && variation.stock < 1) {
      BSnackBarHelpers.warningSnackBar(title: 'Out of Stock');
      return;
    }

    if (variation == null && product.stock < 1) {
      BSnackBarHelpers.warningSnackBar(title: 'Out of Stock');
      return;
    }

    final price =
        variation?.salePrice ??
        variation?.price ??
        product.salePrice ??
        product.price;

    final newCartItem = BCartItemModel(
      productId: product.id,
      quantity: quantity,
      price: price,
      title: product.title,
      image: variation?.image ?? product.thumbnail,
      brandName: product.brand?.name,
      variationId: variation?.id,
      selectedVariation: variation?.attributeValues,
    );

    final existingIndex = cartItems.indexWhere(
      (i) =>
          i.productId == newCartItem.productId &&
          i.variationId == newCartItem.variationId,
    );

    if (existingIndex >= 0) {
      cartItems[existingIndex] = cartItems[existingIndex].copyWith(
        quantity: cartItems[existingIndex].quantity + quantity,
      );
    } else {
      cartItems.add(newCartItem);
    }
    _saveCart();
    BSnackBarHelpers.successSnackBar(
      title: 'Added to Cart',
      message: product.title,
    );
  }

  void removeFromCart(BCartItemModel item) {
    cartItems.remove(item);
    _saveCart();
  }

  void updateQuantity(BCartItemModel item, int quantity) {
    if (quantity < 1) {
      removeFromCart(item);
      return;
    }
    final index = cartItems.indexOf(item);
    if (index >= 0) {
      cartItems[index] = item.copyWith(quantity: quantity);
      _saveCart();
    }
  }

  void clearCart() {
    cartItems.clear();
    _saveCart();
  }

  // Persist cart to GetStorage on every change
  void _saveCart() {
    final json = cartItems.map((i) => i.toJSON()).toList();
    _storage.write(_cartKey, jsonEncode(json));
  }

  // Load cart from GetStorage on app start
  void _loadCart() {
    final json = _storage.read(_cartKey);
    if (json != null) {
      final list = jsonDecode(json) as List;
      cartItems.assignAll(list.map((i) => BCartItemModel.fromMap(i)).toList());
    }
  }
}
