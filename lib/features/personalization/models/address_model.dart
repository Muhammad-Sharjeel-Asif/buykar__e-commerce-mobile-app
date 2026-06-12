import 'package:cloud_firestore/cloud_firestore.dart';

class BAddressModel {
  String id;
  String name;
  String phoneNumber;
  String street;
  String city;
  String state;
  String postalCode;
  String country;
  bool isDefault;

  BAddressModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.street,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    this.isDefault = false,
  });

  String get formattedAddress {
    return '$street $city $state $postalCode, $country';
  }

  static BAddressModel emptyAddress() => BAddressModel(
    id: '',
    name: '',
    phoneNumber: '',
    street: '',
    city: '',
    state: '',
    postalCode: '',
    country: '',
  );

  Map<String, dynamic> toJSON() => {
    'id': id,
    'name': name,
    'phoneNumber': phoneNumber,
    'street': street,
    'city': city,
    'state': state,
    'postalCode': postalCode,
    'country': country,
    'isDefault': isDefault,
  };

  factory BAddressModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final addressData = doc.data()!;

    return BAddressModel(
      id: doc.id,
      name: addressData['name'] ?? '',
      phoneNumber: addressData['phoneNumber'] ?? '',
      street: addressData['street'] ?? '',
      city: addressData['city'] ?? '',
      state: addressData['state'] ?? '',
      postalCode: addressData['postalCode'] ?? '',
      country: addressData['country'] ?? '',
      isDefault: addressData['isDefault'] ?? false,
    );
  }
}
