import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class CartModel {
  String cartId; // Auto-generated
  String userId; // Reference to users
  Timestamp createdAt; // Timestamp for creation
  Timestamp updatedAt; // Timestamp for last update
  String productId; // Reference to products
  RxInt quantity; // Number of items in the cart
  double price;
  String productImg;
  String productQuantity;
  String productname;
  // Price of the product

  CartModel({
    required this.cartId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.productId,
    required this.quantity,
    // required int quantity,
    required this.price,
    required this.productImg,
    required this.productQuantity,
    required this.productname,
  });
  // }) : quantity = RxInt(quantity);

  // Convert a CartModel to a Map (to store in database)
  Map<String, dynamic> toMap() {
    return {
      'cartId': cartId,
      'userId': userId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'productId': productId,
      'quantity': quantity.value,
      'price': price,
      'productImg': productImg,
      'productQuantity': productQuantity,
      'productname': productname,
    };
  }

  // Create a CartModel from a Map (retrieved from database)
  factory CartModel.fromMap(Map<String, dynamic> map) {
    return CartModel(
      cartId: map['cartId'],
      userId: map['userId'],
      createdAt: map['createdAt'] ?? Timestamp.now(),
      updatedAt: map['updatedAt'] ?? Timestamp.now(),
      productId: map['productId'],
      // quantity: map['quantity'],
      quantity: RxInt(map['quantity'] ?? 1),
      price: map['price'].toDouble(), // Ensure price is a double
      productImg: map['productImg'],
      productQuantity: map['productQuantity'],
      productname: map['productname'],
    );
  }
}
