class BCartItemModel {
  String productId;
  int quantity;
  double price;
  String title;
  String? image;
  String? brandName;
  String? variationId; // null for simple products
  Map<String, String>?
  selectedVariation; // e.g. {'Color':'Red','Storage':'128GB'}

  BCartItemModel({
    required this.productId,
    required this.quantity,
    required this.price,
    required this.title,
    this.image,
    this.brandName,
    this.variationId, // null for simple products
    this.selectedVariation, // e.g. {'Color':'Red','Storage':'128GB'}
  });

  BCartItemModel emptyCart() =>
      BCartItemModel(productId: '', quantity: 0, price: 0, title: '');

  // Total price
  double get totalPrice => quantity * price;

  Map<String, dynamic> toJSON() => {
    'productId': productId,
    'quantity': quantity,
    'price': price,
    'title': title,
    'image': image,
    'brandName': brandName,
    'variationId': variationId,
    'selectedVariation': selectedVariation,
  };

  factory BCartItemModel.fromMap(Map<String, dynamic> data) => BCartItemModel(
    productId: data['productId'] ?? '',
    quantity: data['quantity'] ?? 0,
    price: (data['price'] as num?)?.toDouble() ?? 0,
    title: data['title'] ?? '',
    image: data['image'],
    brandName: data['brandName'],
    variationId: data['variationId'],
    selectedVariation: data['selectedVariation'] != null
        ? Map<String, String>.from(data['selectedVariation'])
        : null,
  );

  BCartItemModel copyWith({int? quantity}) => BCartItemModel(
    productId: productId,
    quantity: quantity ?? this.quantity,
    price: price,
    title: title,
    image: image,
    brandName: brandName,
    variationId: variationId,
    selectedVariation: selectedVariation,
  );
}
