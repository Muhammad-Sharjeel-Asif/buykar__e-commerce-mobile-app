class BProductVariationModel {
  String id;
  Map<String, String> attributeValues;
  String? image;
  String? sku;
  double price;
  double? salePrice;
  int stock;
  String? description;

  BProductVariationModel({
    required this.id,
    required this.attributeValues,
    this.image,
    this.sku,
    required this.price,
    this.salePrice,
    required this.stock,
    this.description,
  });

  BProductVariationModel emptyVariationModel() =>
      BProductVariationModel(id: '', attributeValues: {}, price: 0, stock: 0);

  Map<String, dynamic> toJSON() => {
    'id': id,
    'attributeValues': attributeValues,
    'image': image,
    'sku': sku,
    'price': price,
    'salePrice': salePrice,
    'stock': stock,
    'description': description,
  };

  factory BProductVariationModel.fromMap(Map<String, dynamic> doc) =>
      BProductVariationModel(
        id: doc['id'] ?? '',
        attributeValues: Map<String, String>.from(doc['attributeValues'] ?? {}),
        image: doc['image'],
        sku: doc['sku'],
        price: (doc['price'] as num?)?.toDouble() ?? 0,
        salePrice: (doc['salePrice'] as num?)?.toDouble(),
        stock: doc['stock'] ?? 0,
        description: doc['description'],
      );
}
