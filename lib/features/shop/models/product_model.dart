import 'package:buykar/features/shop/models/brand_model.dart';
import 'package:buykar/features/shop/models/product_attribute_model.dart';
import 'package:buykar/features/shop/models/product_variation_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BProductModel {
  String id;
  String title;
  String? sku;
  double price;
  double? salePrice; // null means no active discount
  int stock;
  String thumbnail;
  List<String>? images;
  bool? isFeatured;
  BBrandModel? brand;
  String? description;
  String productType; // 'simple' | 'variable'
  List<String> categoryIds;
  List<BProductAttributeModel>? productAttributes;
  List<BProductVariationModel>? productVariations;

  BProductModel({
    required this.id,
    required this.title,
    this.sku,
    required this.price,
    this.salePrice,
    required this.stock,
    required this.thumbnail,
    this.images,
    this.isFeatured,
    this.brand,
    this.description,
    required this.productType,
    required this.categoryIds,
    this.productAttributes,
    this.productVariations,
  });

  BProductModel emptyProduct() => BProductModel(
    id: '',
    title: '',
    price: 0,
    stock: 0,
    thumbnail: '',
    productType: 'simple',
    categoryIds: [],
  );

  Map<String, dynamic> toJSON() => {
    'id': id,
    'title': title,
    'sku': sku,
    'price': price,
    'salePrice': salePrice,
    'stock': stock,
    'thumbnail': thumbnail,
    'images': images ?? [],
    'isFeatured': isFeatured,
    'brand': brand?.toJSON(),
    'description': description,
    'productType': productType,
    'categoryIds': categoryIds,
    'productAttributes': productAttributes?.map((a) => a.toJSON()).toList(),
    'productVariations': productVariations?.map((v) => v.toJSON()).toList(),
  };

  factory BProductModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final productData = doc.data()!;
    return BProductModel(
      id: doc.id,
      title: productData['title'] ?? '',
      sku: productData['sku'],
      price: (productData['price'] as num?)?.toDouble() ?? 0,
      salePrice: (productData['salePrice'] as num?)?.toDouble(),
      stock: productData['stock'] ?? 0,
      thumbnail: productData['thumbnail'] ?? '',
      images: productData['images'] != null
          ? List<String>.from(productData['images'])
          : [],
      isFeatured: productData['isFeatured'],
      brand: productData['brand'] != null
          ? BBrandModel.fromMap(productData['brand'])
          : null,
      description: productData['description'],
      productType: productData['productType'] ?? 'simple',
      categoryIds: List<String>.from(productData['categoryIds'] ?? []),
      productAttributes: (productData['productAttributes'] as List?)
          ?.map((a) => BProductAttributeModel.fromMap(a))
          .toList(),
      productVariations: (productData['productVariations'] as List?)
          ?.map((v) => BProductVariationModel.fromMap(v))
          .toList(),
    );
  }

  // Discount calculation
  double get discountPrice {
    if (salePrice == null || salePrice! <= 0) return 0;
    return (price - salePrice!) / price * 100;
  }
}
