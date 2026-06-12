import 'package:buykar/features/shop/controllers/cart_controller.dart';
import 'package:buykar/features/shop/controllers/wishlist_controller.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/shop/models/product_variation_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class BProductDetailController extends GetxController {
  static BProductDetailController get instance => Get.find();

  late final BProductModel product;

  final RxMap<String, String> selectedAttributes = <String, String>{}.obs;

  final Rx<BProductVariationModel?> selectedVariation =
      Rx<BProductVariationModel?>(null);

  final RxInt selectedImageIndex = 0.obs;

  @override
  void onInit() {
    product = Get.arguments as BProductModel;
    super.onInit();
  }

  void selectAttribute(String attributeName, String value) {
    selectedAttributes[attributeName] = value;
    _findMatchingVariation();
  }

  void _findMatchingVariation() {
    if (product.productVariations == null ||
        product.productVariations!.isEmpty) {
      selectedVariation.value = null;
      return;
    }

    selectedVariation.value = product.productVariations!.firstWhereOrNull(
      (variation) => selectedAttributes.entries.every(
        (entry) => variation.attributeValues[entry.key] == entry.value,
      ),
    );
  }

  double get currentPrice {
    final v = selectedVariation.value;
    if (v != null) return v.salePrice ?? v.price;
    return product.salePrice ?? product.price;
  }

  double get originalPrice {
    final v = selectedVariation.value;
    if (v != null) return v.price;
    return product.price;
  }

  int get discountPercent {
    final v = selectedVariation.value;
    if (v != null) {
      if (v.salePrice != null && v.salePrice! < v.price && v.price > 0) {
        return ((v.price - v.salePrice!) / v.price * 100).round();
      }
      return 0;
    }
    return product.discountPrice.round();
  }

  int get currentStock {
    final v = selectedVariation.value;
    return v != null ? v.stock : product.stock;
  }

  bool get isInStock => currentStock > 0;

  String get currentDescription {
    final v = selectedVariation.value;
    if (v?.description != null && v!.description!.isNotEmpty) {
      return v.description!;
    }
    return product.description ?? 'No description available.';
  }

  String get currentMainImage {
    final v = selectedVariation.value;
    if (v?.image != null && v!.image!.isNotEmpty) return v.image!;

    final images = allImages;
    if (images.isNotEmpty && selectedImageIndex.value < images.length) {
      return images[selectedImageIndex.value];
    }

    return product.thumbnail;
  }

  List<String> get allImages {
    final result = <String>[];

    if (product.thumbnail.isNotEmpty) {
      result.add(product.thumbnail);
    }

    final extras = product.images ?? [];
    for (final url in extras) {
      if (url.isNotEmpty && !result.contains(url)) {
        result.add(url);
      }
    }

    if (result.isEmpty) return [''];
    return result;
  }

  bool get isWishlisted =>
      BWishListController.instance.isWishlisted(product.id);

  void toggleWishlist() => BWishListController.instance.toggleWishlist(product);

  void addToCart() {
    // For variable products, all attributes must be chosen before adding
    if (product.productType == 'variable') {
      final attrs = product.productAttributes ?? [];

      final allChosen = attrs.every(
        (attr) => selectedAttributes.containsKey(attr.name),
      );

      if (!allChosen) {
        BSnackBarHelpers.warningSnackBar(
          title: 'Select All Options',
          message: 'Please choose all product options first.',
        );
        return;
      }

      if (selectedVariation.value == null) {
        BSnackBarHelpers.warningSnackBar(
          title: 'Not Available',
          message: 'This combination is currently unavailable.',
        );
        return;
      }
    }

    BCartController.instance.addToCart(
      product,
      variation: selectedVariation.value,
    );
  }
}
