import 'package:buykar/features/personalization/models/cart_item_model.dart';
import 'package:buykar/features/utils/constant/enums.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BOrderModel {
  final String id;
  final String userId;
  final BOrderStatus status;
  final double totalAmount;
  final DateTime orderDate;
  final String? paymentMethod;
  final String? deliveryAddress;
  final List<BCartItemModel> items;

  BOrderModel({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.orderDate,
    this.paymentMethod,
    this.deliveryAddress,
    required this.items,
  });

  String get formattedStatus {
    switch (status) {
      case BOrderStatus.pending:
        return 'pending';
      case BOrderStatus.processing:
        return 'processing';
      case BOrderStatus.shipped:
        return 'shipped';
      case BOrderStatus.delivered:
        return 'delivered';
      case BOrderStatus.cancelled:
        return 'cancelled';
    }
  }

  Map<String, dynamic> toJSON() => {
    'id': id,
    'userId': userId,
    'status': status.toString(),
    'totalAmount': totalAmount,
    'orderDate': orderDate.toIso8601String(),
    'paymentMethod': paymentMethod,
    'deliveryAddress': deliveryAddress,
    'items': items.map((i) => i.toJSON()).toList(),
  };

  factory BOrderModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final cartItemData = doc.data()!;

    return BOrderModel(
      id: doc.id,
      userId: cartItemData['userId'] ?? '',
      status: BOrderStatus.values.firstWhere(
        (e) => e.toString() == cartItemData['status'],
        orElse: () => BOrderStatus.pending,
      ),
      totalAmount: (cartItemData['totalAmount'] as num?)?.toDouble() ?? 0,
      orderDate: DateTime.parse(cartItemData['orderDate']),
      paymentMethod: cartItemData['paymentMethod'],
      deliveryAddress: cartItemData['deliveryAddress'],
      items: (cartItemData['items'] as List)
          .map((i) => BCartItemModel.fromMap(i))
          .toList(),
    );
  }
}
