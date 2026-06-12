import 'package:buykar/data/repository/category_repository.dart';
import 'package:buykar/data/repository/product_repository.dart';
import 'package:buykar/features/shop/models/category_model.dart';
import 'package:buykar/features/shop/models/product_model.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:get/get.dart';

class BSubCategoryController extends GetxController {
  static BSubCategoryController get instance => Get.find();

  final _categoryRepo = BCategoryRepository.instance;
  final _productRepo = BProductRepository.instance;

  // The parent category this screen was opened for
  late final BCategoryModel parentCategory;

  // Sub-categories of the parent
  final RxList<BCategoryModel> subCategories = <BCategoryModel>[].obs;

  // Maps subCategoryId → its product list
  final RxMap<String, List<BProductModel>> productsBySubCategory =
      <String, List<BProductModel>>{}.obs;

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    parentCategory = Get.arguments as BCategoryModel;
    _loadData();
    super.onInit();
  }

  Future<void> _loadData() async {
    try {
      isLoading.value = true;

      // 1. Fetch the sub-categories
      final cats = await _categoryRepo.getSubCategories(parentCategory.id);
      subCategories.assignAll(cats);

      // 2. For each sub-category, fetch its products in parallel
      await Future.wait(
        cats.map((cat) async {
          final products = await _productRepo.getProductByCategory(cat.id);
          productsBySubCategory[cat.id] = products;
          // refresh() tells Obx that the map changed
          productsBySubCategory.refresh();
        }),
      );
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Error loading sub-categories',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
