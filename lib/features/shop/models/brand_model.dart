import 'package:cloud_firestore/cloud_firestore.dart';

class BBrandModel {
  String id;
  String name;
  String image;
  bool isFeatured;
  int? productCount;

  BBrandModel({
    required this.id,
    required this.name,
    required this.image,
    this.isFeatured = false,
    this.productCount,
  });

  BBrandModel emptyBrand() => BBrandModel(id: '', name: '', image: '');

  Map<String, dynamic> toJSON() => {
    'id': id,
    'name': name,
    'image': image,
    'isFeatured': isFeatured,
    'productCount': productCount,
  };

  factory BBrandModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return BBrandModel(
      id: doc.id,
      name: d['name'] ?? '',
      image: d['image'] ?? '',
      isFeatured: d['isFeatured'] ?? false,
      productCount: d['productCount'],
    );
  }

  factory BBrandModel.fromMap(Map<String, dynamic> d) => BBrandModel(
    id: d['id'] ?? '',
    name: d['name'] ?? '',
    image: d['image'] ?? '',
    isFeatured: d['isFeatured'] ?? false,
    productCount: d['productCount'],
  );
}
