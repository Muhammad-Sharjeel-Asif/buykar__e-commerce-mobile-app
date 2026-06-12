import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class BWishListController extends GetxController {
  static BWishListController get instance => Get.find();

  final _storage = GetStorage();
  final _key = 'wishlist_ids';

  final RxBool isLoading = false.obs;

  RxList<String> wishListIds = <String>[].obs;
  RxList<BProductModel> wishListProducts = <BProductModel>[].obs;

  @override
  void onInit() {
    _loadWishlist();
    super.onInit();
  }

  bool isWishlisted(String productId) => wishListIds.contains(productId);

  void toggleWishlist(BProductModel product) {
    if (isWishlisted(product.id)) {
      wishListIds.remove(product.id);
      wishListProducts.removeWhere((p) => p.id == product.id);
      _saveWishlist();
      BSnackBarHelpers.successSnackBar(
        title: 'Product Removed',
        message: '${product.title} removed from wishlist',
      );
    } else {
      wishListIds.add(product.id);
      wishListProducts.add(product);
      _saveWishlist();
      BSnackBarHelpers.successSnackBar(
        title: 'Saved!',
        message: '${product.title} added to wishlist',
      );
    }
  }

  void _saveWishlist() => _storage.write(_key, wishListIds.toList());

  void _loadWishlist() {
    final saved = _storage.read<List>(_key);
    if (saved != null) {
      wishListIds.assignAll(saved.map((e) => e.toString()).toList());
    }
  }


  Future<void> loadWishlistProducts() async {
    // If products are already loaded (current session), skip the network call
    if (wishListIds.isEmpty) {
      wishListProducts.clear();
      return;
    }

    // Only fetch if the products list doesn't already match the IDs
    final loadedIds = wishListProducts.map((p) => p.id).toSet();
    final savedIds = wishListIds.toSet();
    if (loadedIds.containsAll(savedIds) && savedIds.containsAll(loadedIds)) {
      return;
    }

    try {
      isLoading.value = true;
      final products = await BProductRepository.instance.getProductsByIds(
        wishListIds.toList(),
      );
      wishListProducts.assignAll(products);
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Could not load wishlist',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
