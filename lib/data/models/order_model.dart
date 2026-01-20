// import 'package:cloud_firestore/cloud_firestore.dart';

// enum OrderStatus {pending, orderConfirmed, outForDelivery, delivered,  cancelled,
// }
// class OrderModel {
//   final String orderId;
//   final String userId;
//   final List<Map<String, dynamic>> items;
//   final Timestamp createdAt;
//   final Timestamp updatedAt;
//   final String addressId;
//   OrderStatus orderStatus;
//   final bool applyCoupon;
//   final String deliveryInstructions;
//   final Map<String,dynamic> totalPrice;
//   final bool express;

//   OrderModel({
//     required this.orderId,
//     required this.userId,
//     required this. items,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.addressId,
//     required this.orderStatus,
//     required this.applyCoupon,
//     required this.deliveryInstructions,
//     required this.totalPrice,
//     required this.express,

//   });

//   // Method to convert the OrderModel to a Map for Firestore
//   Map<String, dynamic> toMap() {
//     return {
//       'orderId' : orderId,
//       'userId': userId,
//       'items':items,
//       'createdAt': createdAt,
//       'updatedAt':updatedAt,
//       'addressId': addressId,
//       'orderStatus': orderStatus.toString().split('.').last,
//       'applyCoupon':applyCoupon,
//       'deliveryInstructions':deliveryInstructions,
//       'totalPrice':totalPrice,
//       'express':express
//     };
//   }

//   factory OrderModel.fromMap(Map<String, dynamic> map) {
//     return OrderModel(
//       orderId: map['orderId'] ?? '',
//       userId: map['userId'] ?? '',
//     items: List<Map<String, dynamic>>.from(map['items'] ?? []),
//     createdAt:map['createdAt'] ?? Timestamp.now(),
//     updatedAt:map['updatedAt'] ?? Timestamp.now(),
//     addressId: map['addressId'] ?? '',
//     orderStatus: OrderStatus.values.firstWhere(
//         (status) => status.toString().split('.').last == map['orderStatus'],

//       ),
//     applyCoupon:map['applyCoupon'] ?? '',
//     deliveryInstructions:map['deliveryInstructions'] ?? '',
//     totalPrice: Map<String, dynamic>.from(map['totalPrice'] ?? {}),
//     express: map['express'] ?? false
//     );
//   }

// }
// String orderStatusToString(OrderStatus status) {
//   switch (status) {
//     case OrderStatus.pending:
//       return 'orderPending';
//     case OrderStatus.orderConfirmed:
//       return 'orderConfirmed';
//     case OrderStatus.outForDelivery:
//       return 'outForDelivery';
//     case OrderStatus.delivered:
//       return 'delivered';
//     case OrderStatus.cancelled:
//       return 'cancelled';
//     default:
//       return 'unknown';
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';

enum OrderStatus {
  orderConfirmed,
  packed,
  outForDelivery,
  delivered,
  returned,
  cancelled,
}

class OrderModel {
  final String orderId;
  final String userId;
  final List<Map<String, dynamic>> items;
  final Timestamp createdAt;
  final Timestamp updatedAt;
  final String addressId;
  OrderStatus orderStatus;
  final bool applyCoupon;
  final String deliveryInstructions;
  final Map<String, dynamic> totalPrice;
  final bool express;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
    required this.addressId,
    required this.orderStatus,
    required this.applyCoupon,
    required this.deliveryInstructions,
    required this.totalPrice,
    required this.express,
  });

  // Method to convert the OrderModel to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'items': items,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'addressId': addressId,
      'orderStatus': orderStatus.toString().split('.').last,
      'applyCoupon': applyCoupon,
      'deliveryInstructions': deliveryInstructions,
      'totalPrice': totalPrice,
      'express': express
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
        orderId: map['orderId'] ?? '',
        userId: map['userId'] ?? '',
        items: List<Map<String, dynamic>>.from(map['items'] ?? []),
        createdAt: map['createdAt'] ?? Timestamp.now(),
        updatedAt: map['updatedAt'] ?? Timestamp.now(),
        addressId: map['addressId'] ?? '',
        // orderStatus: OrderStatus.values.firstWhere(
        //   (status) => status.toString().split('.').last == map['orderStatus'],
        // ),
        orderStatus: _getOrderStatus(map['orderStatus']),
        applyCoupon: map['applyCoupon'] ?? false,
        deliveryInstructions: map['deliveryInstructions'] ?? '',
        totalPrice: Map<String, dynamic>.from(map['totalPrice'] ?? {}),
        express: map['express'] ?? false);
  }
}

// A helper function to handle the orderStatus safely
OrderStatus _getOrderStatus(String? status) {
  if (status == null) {
    return OrderStatus.orderConfirmed; // default value
  }

  try {
    return OrderStatus.values.firstWhere(
      (statusEnum) => statusEnum.toString().split('.').last == status,
      orElse: () => OrderStatus.orderConfirmed, // default value when no match
    );
  } catch (e) {
    print('Error parsing order status: $status');
    return OrderStatus.orderConfirmed; // default value
  }
}

String orderStatusToString(OrderStatus status) {
  switch (status) {
    case OrderStatus.orderConfirmed:
      return 'orderConfirmed';
    case OrderStatus.packed:
      return 'packed';
    case OrderStatus.outForDelivery:
      return 'outForDelivery';
    case OrderStatus.delivered:
      return 'delivered';
    case OrderStatus.returned:
      return 'returned';
    case OrderStatus.cancelled:
      return 'cancelled';
    default:
      return 'unknown';
  }
}
