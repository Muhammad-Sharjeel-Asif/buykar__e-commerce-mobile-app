import 'package:cloud_firestore/cloud_firestore.dart';

class BCategoryModel {
  String id;
  String name;
  String image;
  String parentId;
  bool isFeatured;

  BCategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.parentId = '',
    this.isFeatured = false,
  });

  static BCategoryModel emptyCategory() =>
      BCategoryModel(id: '', name: '', image: '');

  Map<String, dynamic> toJSON() => {
    'id': id,
    'name': name,
    'image': image,
    'parentId': parentId,
    'isFeatured': isFeatured,
  };

  factory BCategoryModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final categoryData = doc.data()!;

    return BCategoryModel(
      id: doc.id,
      name: categoryData['name'] ?? '',
      image: categoryData['image'] ?? '',
      parentId: categoryData['parentId'] ?? '',
      isFeatured: categoryData['isFeatured'] ?? false,
    );
  }

  factory BCategoryModel.toMap(Map<String, dynamic> data) => BCategoryModel(
    id: data['id'] ?? '',
    name: data['name'] ?? '',
    image: data['image'] ?? '',
    parentId: data['parentId'] ?? '',
    isFeatured: data['isFeatured'] ?? '',
  );
}
