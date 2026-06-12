class BProductAttributeModel {
  String name;
  List<String>? values;

  BProductAttributeModel({required this.name, this.values});

  Map<String, dynamic> toJSON() => {'name': name, 'values': values};

  factory BProductAttributeModel.fromMap(Map<String, dynamic> data) {
    return BProductAttributeModel(
      name: data['name'] ?? '',
      values: List<String>.from(data['values'] ?? []),
    );
  }
}
