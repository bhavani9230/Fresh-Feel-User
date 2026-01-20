import 'package:cloud_firestore/cloud_firestore.dart';

class OrderConfirmCollection {
  final String orderId;
  final String userId;
  final String userAddressId; // Address as a simple string
  final double totalAmount;
  final List<Map<String, dynamic>> items; // List of item names or IDs
  final String? confirmOrderId; // Unique collection identifier
  final bool isExpress;
  final Timestamp createdAt; // Firestore Timestamp for creation
  final Timestamp updatedAt;
  final Timestamp ordercreatedAt;
  final String orderInstructions;

  OrderConfirmCollection({
    required this.orderId,
    required this.userId,
    required this.userAddressId,
    required this.totalAmount,
    required this.items,
    this.confirmOrderId,
    required this.isExpress,
    required this.createdAt,
    required this.updatedAt,
    required this.ordercreatedAt,
    required this.orderInstructions
  });

  // Converts OrderConfirmCollection object to a map for Firestore storage
  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'userAddressId': userAddressId,
      'totalAmount': totalAmount,
      'items': items,
      'confirmOrderId': confirmOrderId,
      'isExpress': isExpress,
      'createdAt': createdAt, // Store as Firestore Timestamp
      'updatedAt': updatedAt,
      'ordercreatedAt': ordercreatedAt,
      'orderInstructions': orderInstructions
    };
  }

  // Factory constructor to create OrderConfirmCollection object from Firestore map
  factory OrderConfirmCollection.fromMap(Map<String, dynamic> map) {
    return OrderConfirmCollection(
        orderId: map['orderId'] ?? '',
        userId: map['userId'] ?? '',
        userAddressId: map['userAddressId'] ?? '',
        totalAmount: map['totalAmount']?.toDouble() ?? 0.0,
        items: List<Map<String, dynamic>>.from(map['items'] ?? []),
        confirmOrderId: map['confirmOrderId'] ?? '',
        isExpress: map['isExpress'] ?? false,
        createdAt:
            map['createdAt'] ?? Timestamp.now(), // Use Firestore Timestamp
        updatedAt: map['updatedAt'] ?? Timestamp.now(),
        ordercreatedAt: map['ordercreatedAt'] ?? Timestamp.now(),
        orderInstructions: map['orderInstructions'] ?? '');
  }
}
