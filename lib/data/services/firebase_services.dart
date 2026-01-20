import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vavfoods/data/models/confirmOrder_model.dart';
import 'package:vavfoods/data/models/query_model.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/data/models/user_address_model.dart';
import 'package:vavfoods/data/models/user_model.dart';
import 'package:vavfoods/data/models/wishlist_model.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/notifications/notification_controller.dart';
import '../../globals/cart_globals.dart';
import '../../presentation/screens/myaddress/service_bottomsheet.dart';
import '../../presentation/widgets/custom_snackbar.dart';
import '../models/cart_model.dart';
import '../models/category_model.dart';
import '../models/messages_model.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';
import '../interfaces/api_interface.dart';
import 'package:http/http.dart' as http;

class FirebaseService implements ApiInterface {
  final NotificationController notificationController = NotificationController();
  String stripeSecretKey = dotenv.env['STRIPE_SECRET_KEY']!;

  @override
  Future<List<CategoryModel>> getCategories() async {
    QuerySnapshot snapshot =
        await Globals.firestore.collection('categories').get();

    List<CategoryModel> categories = snapshot.docs.map((doc) {
      return CategoryModel.fromMap(doc.data() as Map<String, dynamic>);
    }).toList();

    return categories;
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    QuerySnapshot snapshot = await Globals.firestore
        .collection('products')
        .where('categoryId', isEqualTo: category)
        .get();

    List<ProductModel> products = snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return ProductModel.fromMap(data);
    }).toList();

    return products;
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    List<ProductModel> products = [];
    try {
      QuerySnapshot snapshot =
          await Globals.firestore.collection('products').get();

      products = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ProductModel.fromMap(data);
      }).toList();
    } catch (e) {
      print(e);
    }

    return products;
  }

  @override
  Future<String> addItemToCart(CartModel cartModel) async {
    try {
      String? userId = Globals.userId;
      if (userId == null) {
        return 'User not Logged in';
      }

      cartModel.createdAt = Timestamp.now();
      cartModel.updatedAt = Timestamp.now();
      cartModel.cartId = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc()
          .id;

      CollectionReference cartRef =
          Globals.firestore.collection('users').doc(userId).collection('cart');

      await cartRef.doc(cartModel.cartId).set(cartModel.toMap());
      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<String> updateCartItem(String cartId, int quantity) async {
    try {
      String? userId = Globals.userId;
      if (userId == null) {
        return 'User not Logged in';
      }

      CollectionReference cartRef =
          Globals.firestore.collection('users').doc(userId).collection('cart');

      await cartRef.doc(cartId).update({
        'quantity': quantity,
        'updatedAt': Timestamp.now(),
      });
      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<String> removeItemFromCart(String cartId) async {
    try {
      String? userId = Globals.userId;
      if (userId == null) {
        return 'User not Logged in';
      }

      CollectionReference cartRef =
          Globals.firestore.collection('users').doc(userId).collection('cart');

      await cartRef.doc(cartId).delete();
      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<List<CartModel>> fetchCartItems() async {
    try {
      String? userId = Globals.userId;
      if (userId == null) {
        throw Exception("User not logged in");
      }

      CollectionReference cartRef =
          Globals.firestore.collection('users').doc(userId).collection('cart');

      QuerySnapshot snapshot = await cartRef.get();

      return snapshot.docs.map((doc) {
        return CartModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print("Error fetching cart items: $e");
      return [];
    }
  }

  //wishlist

  @override
  Future<List<WishListModel>> addItemToWishlist(String productId) async {
    List<WishListModel> wishlistList = [];
    try {
      User? user = Globals.auth.currentUser;
      if (user == null) {
        print('User not logged in');
        return [];
      }

      DocumentReference docRef = Globals.firestore
          .collection("users")
          .doc(user.uid)
          .collection('wishlist')
          .doc(productId);
      final String wishlistId = docRef.id;

      final WishListModel wishListModel = WishListModel(
        wishlistId: wishlistId,
        userId: user.uid,
        productId: productId,
        createdAt: Timestamp.now(),
      );
      await docRef.set(wishListModel.toMap());

      wishlistList.add(wishListModel);
    } catch (e) {
      print("Error in adding the wishlist $e");
    }
    return wishlistList;
  }

  @override
  Stream<List<ProductModel>> fetchWishlistItems() {
    String? userId = Globals.userId;
    if (userId == null) {
      return Stream.value([]);
    }

    // Listen to the user's wishlist collection
    final wishlistRef = Globals.firestore
        .collection("users")
        .doc(userId)
        .collection('wishlist');

    return wishlistRef.snapshots().asyncMap((wishlistSnapshot) async {
      List<ProductModel> products = [];

      // Extract product IDs from wishlist items
      List<String> productIds = wishlistSnapshot.docs
          .map((doc) => doc['productId'] as String)
          .toList();

      // Fetch each product’s details based on its ID
      for (String productId in productIds) {
        final productSnapshot =
            await Globals.firestore.collection("products").doc(productId).get();

        if (productSnapshot.exists) {
          final productData = productSnapshot.data();
          if (productData != null) {
            products.add(ProductModel.fromMap(productData));
          }
        } else {
          print("Product not found for ID: $productId");
        }
      }
      return products;
    });
  }

  @override
  Future<ProductModel?> getWishlistDetailsByProductById(
      String productId) async {
    try {
      User? user = Globals.auth.currentUser;
      if (user == null) {
        throw Exception("User not logged in");
      }

      final doc = await Globals.firestore
          .collection('users')
          .doc(user.uid)
          .collection('wishlist')
          .doc(productId)
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        return ProductModel.fromMap(data);
      } else {
        print("No wishlist item found for product ID: $productId");
        return null;
      }
    } catch (e) {
      print("Error fetching product: $e");
      return null;
    }
  }

  @override
  Future<String> removeItemFromWishlist(String wishlistId) async {
    try {
      String? userId = Globals.userId;
      if (userId == null) {
        return 'User not Logged in';
      }

      CollectionReference wishlistRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('wishlist');

      await wishlistRef.doc(wishlistId).delete();
      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<List<String>> checkStock() async {
    try {
      List<String> outOfStockMessages = [];

      for (final cartItem in CartGlobals.cartItems) {
        final productId = cartItem.productId;
        final orderedQuantity =
            CartGlobals.productCartData[productId]!.cartItemQuantity.value;

        DocumentSnapshot productDoc = await FirebaseFirestore.instance
            .collection('products')
            .doc(productId)
            .get();

        if (productDoc.exists) {
          int stockQuantity = productDoc['stockQuantity'] ?? 0;

          // Check if stock is sufficient
          if (stockQuantity < orderedQuantity) {
            outOfStockMessages.add(
                "${cartItem.productname}|${cartItem.productImg}|Available: $stockQuantity");
          }
        } else {
          outOfStockMessages.add(
              "${cartItem.productname}|${cartItem.productImg}|Unavailable");
        }
      }

      return outOfStockMessages;
    } catch (e) {
      print("Error in checkStock: $e");
      return [];
    }
  }

  // @override
  // Future<String> saveOrder(
  //     String userId,
  //     List<CartModel> cartItems,
  //     String address,
  //     double totalAmount,
  //     double deliveryTip,
  //     double taxeAmount,
  //     double cartAmount,
  //     double deliveryHandling,
  //     double expressDelivery,
  //     bool isExpressDelivery,
  //     String deliveryInstructions) async {
  //   try {
  //     final CollectionReference userOrderRef = Globals.firestore
  //         .collection('users')
  //         .doc(userId)
  //         .collection('userOrders');
  //  // Generate the date-based prefix
  //     String datePrefix = DateTime.now()
  //         .toUtc()
  //         .toIso8601String()
  //         .substring(0, 10)
  //         .replaceAll('-', '');

  //     // Retrieve existing orders for the user to determine the next sequence number
  //     QuerySnapshot snapshot = await userOrderRef
  //         .where('orderId', isGreaterThanOrEqualTo: '$datePrefix-')
  //         .where('orderId', isLessThan: '$datePrefix-~') // Sort by string order
  //         .orderBy('orderId', descending: true)
  //         .limit(1)
  //         .get();

  //     int sequence = 1; // Start with 001 if no orders exist for the date
  //     if (snapshot.docs.isNotEmpty) {
  //       // Extract the sequence number from the last order ID
  //       String lastOrderId = snapshot.docs.first['orderId'];
  //       String lastSequence = lastOrderId.split('-').last;
  //       sequence = int.parse(lastSequence) + 1;
  //     }

  //     // Format the sequence number as a 3-digit string
  //     String sequenceStr = sequence.toString().padLeft(3, '0');

  //     // Combine the date prefix and sequence number to create the order ID
  //     String orderId = 'VAV$datePrefix-$sequenceStr';

  //     // String orderId = userOrderRef.doc().id;

  //     List<Map<String, dynamic>> items = cartItems
  //         .map((item) => {
  //               'productId': item.productId,
  //               'quantity': item.quantity.value,
  //               'price': item.price * item.quantity.value,
  //             })
  //         .toList();

  //     Map<String, dynamic> totalPrice = {
  //       'cartAmount': cartAmount,
  //       'taxes': taxeAmount,
  //       'deliveryHandling': deliveryHandling,
  //       'tipAmount': deliveryTip,
  //       'expressDelivery': expressDelivery,
  //       'totalAmount': totalAmount
  //     };

  //     // Create the order model
  //     OrderModel order = OrderModel(
  //       orderId: orderId,
  //       userId: userId,
  //       items: items,
  //       createdAt: Timestamp.now(),
  //       addressId: address,
  //       orderStatus: OrderStatus.orderConfirmed, // Keep as enum
  //       applyCoupon: false,
  //       deliveryInstructions: deliveryInstructions,
  //       updatedAt: Timestamp.now(),
  //       totalPrice: totalPrice,
  //       express: expressDelivery != 0.0 ? true : false,
  //     );

  //     // Save order to the user's order collection
  //     await userOrderRef.doc(orderId).set(order.toMap());

  //     // Update stock quantity for each ordered product
  //     await _updateStockForOrderedProducts(cartItems);

  //     // Store the order in delivery subcollections
  //     await storeOrderConfirmationInDeliverySubcollections(
  //         orderId,
  //         userId,
  //         address,
  //         totalAmount,
  //         items,
  //         isExpressDelivery,
  //         Timestamp.now(),
  //         deliveryInstructions);

  //     return 'Success';
  //   } catch (e) {
  //     return '$e';
  //   }
  // }

  @override
  Future<String> saveOrder(
    String userId,
    List<CartModel> cartItems,
    String address,
    double totalAmount,
    double deliveryTip,
    double taxeAmount,
    double cartAmount,
    double deliveryHandling,
    double expressDelivery,
    bool isExpressDelivery,
    String deliveryInstructions,
  ) async {
    try {
      if (cartItems.length > 10) {
        final chunk1 = cartItems.sublist(0, 10);
        final chunk2 = cartItems.sublist(10);
        await _updateStockForOrderedProducts(chunk1);
        await _updateStockForOrderedProducts(chunk2);
      } else {
        // For smaller cart sizes, update stock directly
        await _updateStockForOrderedProducts(cartItems);
      }

      final CollectionReference userOrderRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('userOrders');

      // Generate the date-based prefix
      String datePrefix = DateTime.now()
          .toUtc()
          .toIso8601String()
          .substring(0, 10)
          .replaceAll('-', '');

      // Get current time in microseconds
      int microseconds = DateTime.now().microsecondsSinceEpoch;

      // Combine date prefix with microseconds to create a unique order ID
      String orderId = 'VAV$datePrefix-$microseconds';
      final cartSnapshot = List<CartModel>.from(cartItems);

      List<Map<String, dynamic>> items = cartSnapshot.map((item) {
        //  print(
        //     'Product ID: ${item.productId}, Quantity: ${item.quantity.value}, Price: ${item.price}');
        final int validatedQuantity =
            item.quantity.value < 1 ? 1 : item.quantity.value;

        return {
          'productId': item.productId,
          'quantity': item.quantity.value,
          // 'price': item.price * item.quantity.value,
          'price': item.price * validatedQuantity,
        };
      }).toList();

      Map<String, dynamic> totalPrice = {
        'cartAmount': cartAmount,
        'taxes': taxeAmount,
        'deliveryHandling': deliveryHandling,
        'tipAmount': deliveryTip,
        'expressDelivery': expressDelivery,
        'totalAmount': totalAmount
      };

      // Create the order model
      OrderModel order = OrderModel(
        orderId: orderId,
        userId: userId,
        items: items,
        createdAt: Timestamp.now(),
        addressId: address,
        orderStatus: OrderStatus.orderConfirmed, // Keep as enum
        applyCoupon: false,
        deliveryInstructions: deliveryInstructions,
        updatedAt: Timestamp.now(),
        totalPrice: totalPrice,
        express: expressDelivery != 0.0 ? true : false,
      );

      // Save order to the user's order collection
      // print('Final items being saved: $items');
      await userOrderRef.doc(orderId).set(order.toMap());
      // print('Order saved with items: ${order.toMap()['items']}');

      // Update stock quantity for each ordered product
      // await _updateStockForOrderedProducts(cartItems);
      //  await _updateStockForOrderedProducts(List<CartModel>.from(cartItems));

      // Store the order in delivery subcollections
      await storeOrderConfirmationInDeliverySubcollections(
        orderId,
        userId,
        address,
        totalAmount,
        items,
        isExpressDelivery,
        Timestamp.now(),
        deliveryInstructions,
      );

      return 'Success';
    } catch (e) {
      return '$e';
    }
  }
  //Future<String> saveOrder(
  //   String userId,
  //   List<CartModel> cartItems,
  //   String address,
  //   double totalAmount,
  //   double deliveryTip,
  //   double taxeAmount,
  //   double cartAmount,
  //   double deliveryHandling,
  //   double expressDelivery,
  //   bool isExpressDelivery,
  //   String deliveryInstructions,
  // ) async {
  //   try {
  //     // Split cartItems into chunks if the length exceeds 10
  //     if (cartItems.length > 10) {
  //       final chunk1 = cartItems.sublist(0, 10);
  //       final chunk2 = cartItems.sublist(10);
  //
  //       // Save the first chunk
  //       await saveCartChunk(chunk1);
  //
  //       // Save the second chunk
  //       await saveCartChunk(chunk2);
  //
  //       return 'Success';
  //     }
  //
  //     // For smaller cart sizes, process normally
  //     final CollectionReference userOrderRef = Globals.firestore
  //         .collection('users')
  //         .doc(userId)
  //         .collection('userOrders');
  //
  //     String datePrefix = DateTime.now()
  //         .toUtc()
  //         .toIso8601String()
  //         .substring(0, 10)
  //         .replaceAll('-', '');
  //
  //     int microseconds = DateTime.now().microsecondsSinceEpoch;
  //     String orderId = 'VAV$datePrefix-$microseconds';
  //
  //     List<Map<String, dynamic>> items = cartItems
  //         .map((item) => {
  //               'productId': item.productId,
  //               'quantity': item.quantity.value,
  //               'price': item.price * item.quantity.value,
  //             })
  //         .toList();
  //
  //     Map<String, dynamic> totalPrice = {
  //       'cartAmount': cartAmount,
  //       'taxes': taxeAmount,
  //       'deliveryHandling': deliveryHandling,
  //       'tipAmount': deliveryTip,
  //       'expressDelivery': expressDelivery,
  //       'totalAmount': totalAmount
  //     };
  //
  //     OrderModel order = OrderModel(
  //       orderId: orderId,
  //       userId: userId,
  //       items: items,
  //       createdAt: Timestamp.now(),
  //       addressId: address,
  //       orderStatus: OrderStatus.orderConfirmed,
  //       applyCoupon: false,
  //       deliveryInstructions: deliveryInstructions,
  //       updatedAt: Timestamp.now(),
  //       totalPrice: totalPrice,
  //       express: expressDelivery != 0.0 ? true : false,
  //     );
  //
  //     await userOrderRef.doc(orderId).set(order.toMap());
  //     await _updateStockForOrderedProducts(cartItems);
  //
  //     await storeOrderConfirmationInDeliverySubcollections(
  //       orderId,
  //       userId,
  //       address,
  //       totalAmount,
  //       items,
  //       isExpressDelivery,
  //       Timestamp.now(),
  //       deliveryInstructions,
  //     );
  //
  //     return 'Success';
  //   } catch (e) {
  //     return '$e';
  //   }
  // }

  Future<void> saveCartChunk(List<CartModel> cartChunk) async {
    final CollectionReference productsRef =
        Globals.firestore.collection('products');

    for (final cartItem in cartChunk) {
      final String productId = cartItem.productId;
      final int orderedQuantity = cartItem.quantity.value;

      DocumentSnapshot productDoc = await productsRef.doc(productId).get();

      if (productDoc.exists) {
        int currentStock = productDoc['stockQuantity'] ?? 0;

        // Reduce the stock quantity
        int updatedStock = currentStock - orderedQuantity;

        // Ensure stock doesn't go negative
        updatedStock = updatedStock < 0 ? 0 : updatedStock;

        // Update the stockQuantity in the database
        await productsRef
            .doc(productId)
            .update({'stockQuantity': updatedStock});
      }
    }
  }

  // Future<void> _updateStockForOrderedProducts(List<CartModel> cartItems) async {
  //   try {
  //     final CollectionReference productsRef =
  //         Globals.firestore.collection('products');
  //
  //     for (final cartItem in cartItems) {
  //       final String productId = cartItem.productId;
  //       final int orderedQuantity = cartItem.quantity.value;
  //
  //       DocumentSnapshot productDoc = await productsRef.doc(productId).get();
  //
  //       if (productDoc.exists) {
  //         int currentStock = productDoc['stockQuantity'] ?? 0;
  //
  //         // Reduce the stock quantity
  //         int updatedStock = currentStock - orderedQuantity;
  //
  //         // Ensure stock doesn't go negative
  //         updatedStock = updatedStock < 0 ? 0 : updatedStock;
  //
  //         // Update the stockQuantity in the database
  //         await productsRef
  //             .doc(productId)
  //             .update({'stockQuantity': updatedStock});
  //       }
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  Future<void> _updateStockForOrderedProducts(List<CartModel> cartItems) async {
    try {
      final CollectionReference productsRef =
          Globals.firestore.collection('products');

      for (final cartItem in cartItems) {
        final String productId = cartItem.productId;
        final int orderedQuantity = cartItem.quantity.value;

        await Globals.firestore.runTransaction((transaction) async {
          DocumentSnapshot productDoc =
              await transaction.get(productsRef.doc(productId));

          if (productDoc.exists) {
            int currentStock = productDoc['stockQuantity'] ?? 0;

            // Calculate updated stock
            int updatedStock = currentStock - orderedQuantity;
            updatedStock = updatedStock < 0 ? 0 : updatedStock;

            // Update stock within the transaction
            transaction.update(
                productsRef.doc(productId), {'stockQuantity': updatedStock});
          }
        });
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<List<OrderModel>> fetchUserOrders(String userId) {
    try {
      final CollectionReference userOrderRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('userOrders');

      return userOrderRef.snapshots().map((snapshot) {
        return snapshot.docs.map((doc) {
          return OrderModel.fromMap(doc.data() as Map<String, dynamic>);
        }).toList();
      });
    } catch (e) {
      throw Exception('$e');
    }
  }

  @override
  Future<String> addRating(
      String productId, String userId, double rating) async {
    try {
      CollectionReference ratingsRef = Globals.firestore
          .collection('products')
          .doc(productId)
          .collection('ratingsAndReviews');

      DocumentReference productRef =
          Globals.firestore.collection('products').doc(productId);

      // Add or update user's rating in the ratings subcollection
      await ratingsRef.doc(userId).set({
        'rating': rating,
      }, SetOptions(merge: true)); // Only update the rating field

      // Fetch current product data to update overall rating
      DocumentSnapshot productSnapshot = await productRef.get();
      double currentOverallRating = productSnapshot.get('overAllRating') ?? 0.0;
      int reviewCount = productSnapshot.get('reviewCount') ?? 0;

      // Calculate new overall rating
      double newOverallRating =
          ((currentOverallRating * reviewCount) + rating) / (reviewCount + 1);

      // Update product's overall rating and review count
      await productRef.update({
        'overAllRating': newOverallRating,
        'reviewCount': reviewCount + 1,
      });

      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<String> addReview(
      String productId, String userId, String review) async {
    try {
      CollectionReference reviewsRef = Globals.firestore
          .collection('products')
          .doc(productId)
          .collection('ratingsAndReviews');

      // Add or update user's review in the ratings subcollection
      await reviewsRef.doc(userId).set({
        'review': review,
      }, SetOptions(merge: true)); // Only update the review field

      return 'Success';
    } catch (e) {
      return '$e';
    }
  }

  @override
  Future<Map<String, dynamic>> fetchProductRating(String productId) async {
    try {
      DocumentReference productRef =
          Globals.firestore.collection('products').doc(productId);

      DocumentSnapshot productSnapshot = await productRef.get();

      if (productSnapshot.exists) {
        // Extract 'overAllRating' and 'reviewCount' from the document
        var data = productSnapshot.data() as Map<String, dynamic>;
        double overAllRating = data['overAllRating'] ?? 0.0;
        int reviewCount = data['reviewCount'] ?? 0;

        // Return them in a map
        return {
          'overAllRating': overAllRating,
          'reviewCount': reviewCount,
        };
      } else {
        print('Product not found');
        return {
          'overAllRating': 0.0,
          'reviewCount': 0,
        };
      }
    } catch (e) {
      print('Error fetching product rating: $e');
      return {
        'overAllRating': 0.0,
        'reviewCount': 0,
      };
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchAllReviews(String productId) async {
    try {
      CollectionReference ratingsRef = Globals.firestore
          .collection('products')
          .doc(productId)
          .collection('ratingsAndReviews');

      QuerySnapshot reviewsSnapshot = await ratingsRef.get();

      // Extract reviews from documents
      List<Map<String, dynamic>> reviews = reviewsSnapshot.docs.map((doc) {
        final data = doc.data()
            as Map<String, dynamic>; // Cast doc.data() to Map<String, dynamic>
        return {
          'userId': doc.id,
          'rating': data['rating'],
          if (data.containsKey('review'))
            'review': data['review'], // Include review only if it exists
        };
      }).toList();

      return reviews;
    } catch (e) {
      print('Error fetching reviews: $e');
      return [];
    }
  }

  @override
  Future<ProductModel?> fetchsingleProductFromFirebase(String productId) async {
    try {
      DocumentSnapshot productDoc =
          await Globals.firestore.collection('products').doc(productId).get();
      if (productDoc.exists) {
        return ProductModel.fromMap(productDoc.data() as Map<String, dynamic>);
      }
    } catch (e) {
      print("Error in fetching the single product : $e");
    }
    return null;
  }

  //increament product quantity in firebase
  @override
  Future<void> incrementProductQuantity(String cartId, int newQuantity) async {
    try {
      await Globals.firestore
          .collection('users')
          .doc(Globals.userId)
          .collection('cart')
          .doc(cartId)
          .update({
        'quantity': newQuantity,
      });
    } catch (e) {
      print("Error in incrementing product quantity: $e");
    }
  }

  // Decrement product quantity in Firebase
  @override
  Future<void> decrementProductQuantity(String cartId, int newQuantity) async {
    try {
      await Globals.firestore
          .collection('users')
          .doc(Globals.userId)
          .collection('cart')
          .doc(cartId)
          .update({
        'quantity': newQuantity,
      });
    } catch (e) {
      print("Error in decrementing product quantity: $e");
    }
  }

  @override
  Future<String?> getCategoryIdByName(String categoryName) async {
    try {
      // Query Firestore for the category document where categoryName is equal to "Fruits"
      QuerySnapshot querySnapshot = await Globals.firestore
          .collection('categories')
          .where('categoryName', isEqualTo: categoryName)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first
            .id; // or querySnapshot.docs.first.get('categoryId') if it's a field
      } else {
        print("Category not found");
        return null;
      }
    } catch (e) {
      print("Error fetching categoryId: $e");
      return null;
    }
  }

  @override
  Future<List<QueryModel>> fetchDefaultQueries() async {
    try {
      QuerySnapshot snapshot =
          await Globals.firestore.collection('quires').get();
      return snapshot.docs
          .map((doc) => QueryModel.fromDocument(
              doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('$e');
    }
  }

  @override
  Future<String> postTicket(TicketModel ticket, List<XFile> images) async {
    try {
      final String customId =
          '${Globals.firestore.collection('tickets').doc().id}-${ticket.userId}';
      ticket.id = customId.split('-').first;

      // Initialize an empty list to store image URLs
      List<String> imageUrls = [];

      // Upload images to Firebase Storage and get their URLs
      for (var image in images) {
        String fileName =
            '${ticket.id}_${DateTime.now().millisecondsSinceEpoch}_${image.name}';
        final ref =
            FirebaseStorage.instance.ref().child('ticket_images/$fileName');

        if (kIsWeb) {
          // Handle web image upload
          final bytes = await image.readAsBytes();
          final metadata = SettableMetadata(
              contentType: 'image/${image.name.split('.').last}');
          await ref.putData(bytes, metadata);
        } else {
          // Handle mobile/desktop image upload
          await ref.putFile(File(image.path));
        }

        // Get the download URL and add it to the list
        final url = await ref.getDownloadURL();
        imageUrls.add(url);
      }

      // Update the ticket model with image URLs
      ticket.imageUrls = imageUrls;

      final ticketRef =
          await Globals.firestore.collection('tickets').doc(customId);

      ticketRef.set(ticket.toMap());

      // Retrieve the DocumentSnapshot after it's created
      DocumentSnapshot documentSnapshot = await ticketRef.get();

      // Convert the DocumentSnapshot to TicketModel
      final generatedTicket =
          TicketModel.fromDocumentSnapshot(documentSnapshot);

      if (generatedTicket.id.isNotEmpty) {
        await sendMessage(
            customId,
            MessageModel(
              message: generatedTicket.title,
              isFromUser: true,
              timestamp: Timestamp.now(),
              images: generatedTicket.imageUrls ?? [],
            ));
      }

      return customId;
    } catch (e) {
      throw Exception('Failed to post ticket $e');
    }
  }

  @override
  Future<List<TicketModel>> fetchTicketsByUserId(String userId) async {
    try {
      final QuerySnapshot querySnapshot =
          await Globals.firestore.collection('tickets').get();

      final userTickets = querySnapshot.docs.where((doc) {
        final docIdParts = doc.id.split('-');
        return docIdParts.isNotEmpty && docIdParts.last == userId;
      }).toList();

      final List<TicketModel> ticketModels = userTickets.map((doc) {
        return TicketModel.fromDocumentSnapshot(doc);
      }).toList();

      return ticketModels;
    } catch (e) {
      print('Error fetching user tickets: $e');
      return [];
    }
  }

  @override
  Stream<List<MessageModel>> getConversationStream(String ticketId) {
    return Globals.firestore
        .collection('tickets')
        .doc(ticketId)
        .collection('conversations')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((querySnapshot) {
      return querySnapshot.docs.map((doc) {
        return MessageModel.fromDocumentSnapshot(doc);
      }).toList();
    });
  }

  @override
  Future<void> sendMessage(String ticketId, MessageModel message) async {
    final conversationRef = Globals.firestore
        .collection('tickets')
        .doc(ticketId)
        .collection('conversations');

    await conversationRef.add(message.toMap());
  }

  @override
  Future<bool> isConversationExists(String ticketId) async {
    try {
      // Use the ticket ID and user ID to check the specific conversation
      final conversationRef = FirebaseFirestore.instance
          .collection(
              'tickets') // Assuming this is your top-level collection for tickets
          .doc(ticketId) // Combining ticket ID and user ID
          .collection('conversations');

      // Query to check if there is any message in this specific conversation
      final querySnapshot = await conversationRef.limit(1).get();

      // If there are any documents (messages), the conversation exists
      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      // Handle errors gracefully
      return false;
    }
  }

  @override
  Future<Map<String, dynamic>> createPaymentIntent(
      String email, double amount) async {
    final String _paymentIntentUrl =
        "https://stripepaymentintentrequest-vhlccvb23a-uc.a.run.app";
    final response = await http.post(
      Uri.parse(_paymentIntentUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'email': email,
        'amount': amount.toString(),
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create payment intent');
    }
  }

  Future<bool> addAddress(
    String zipCode,
    // String country,
    String state,
    // String district,
    String city,
    String street,
    String platNo,
    AddressLocation location,
    String contactNo,
    String landmark,
  ) async {
    try {
      print('Checking if pincode $zipCode exists in service locations...');

      // Fetch all documents in the 'service_locations' collection
      final querySnapshot =
          await Globals.firestore.collection('service_locations').get();

      bool isPincodeValid = false;

      // Loop through documents to check for matching zipCode
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['zipCode'] == zipCode) {
          isPincodeValid = true; // Match found
          break;
        }
      }

      // If no match found, show an error message and exit early
      if (!isPincodeValid) {
        showServiceUnavailableBottomSheet(Get.context!);
        return false; // Exit early since the pincode is invalid
      }

      // Create a unique ID for the address
      String addressId = Globals.firestore
          .collection('users')
          .doc(Globals.userId)
          .collection('addresses')
          .doc()
          .id;

      // Create the UserAddressModel instance
      UserAddressModel addressModel = UserAddressModel(
        id: addressId,
        zipCode: zipCode,
        // country: country,
        state: state,
        // district: district,
        city: city,
        street: street,
        platNo: platNo,
        location: location,
        contactNo: contactNo,
        landmark: landmark,
      );

      // Save the address to Firestore
      await Globals.firestore
          .collection('users')
          .doc(Globals.userId)
          .collection('addresses')
          .doc(addressId)
          .set(addressModel.toMap());

      // CustomToast.showSuccess("Address added successfully.");
      return true; // Address added successfully
    } catch (e) {
      print('Error adding address: $e');
      CustomToast.showError("An error occurred while adding the address.");
      return false; // Return false if there's an error
    }
  }

  @override
  Future<List<UserAddressModel>> fetchUserAddresses(String userId) async {
    List<UserAddressModel> addresses = [];
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print('User not logged in');
        return [];
      }

      // Reference to the addresses subcollection for the current user
      CollectionReference addressCollectionRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('addresses');

      QuerySnapshot snapshot = await addressCollectionRef.get();
      addresses = snapshot.docs
          .map((doc) =>
              UserAddressModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      print('Fetched ${addresses.length} addresses successfully');
    } catch (e) {
      print("Error fetching addresses: $e");
    }
    return addresses;
  }

  @override
  Future<void> deleteUserAddress(String addressId, String userId) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print('User not logged in');
        return;
      }

      // Reference to the address document for the current user
      DocumentReference addressDocRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .doc(addressId);

      await addressDocRef.delete();
      print('Address deleted successfully');
    } catch (e) {
      print("Error deleting the address: $e");
    }
  }

  @override
  Future<void> updateAddress(
      UserAddressModel addressModel, String userId) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print('User not logged in');
        return;
      }
      print(
          'Checking if pincode ${addressModel.zipCode} exists in service locations...');

      // Fetch all documents in the 'service_locations' collection
      final querySnapshot =
          await Globals.firestore.collection('service_locations').get();

      bool isPincodeValid = false;

      // Loop through documents to check for matching zipCode
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['zipCode'] == addressModel.zipCode) {
          isPincodeValid = true; // Match found
          
          break;
        }
      }

      // If no match found, show an error message and exit early
      if (!isPincodeValid) {
        showServiceUnavailableBottomSheet(Get.context!);
        print('Address didnt updated successfully');
        return;
      }

      // Reference to the address document for the current user
      DocumentReference addressDocRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .doc(addressModel.id);

      await addressDocRef.update(addressModel.toMap());
      print('Address updated successfully');
    } catch (e) {
      print("Error updating the address: $e");
    }
  }

  // @override
  // Future<void> updateAddress(
  //     UserAddressModel addressModel, String userId) async {
  //   try {
  //     User? user = FirebaseAuth.instance.currentUser;
  //     if (user == null) {
  //       print('User not logged in');
  //       return;
  //     }
  //
  //     // Reference to the address document for the current user
  //     DocumentReference addressDocRef = Globals.firestore
  //         .collection('users')
  //         .doc(userId)
  //         .collection('addresses')
  //         .doc(addressModel.id);
  //
  //     await addressDocRef.update(addressModel.toMap());
  //     print('Address updated successfully');
  //   } catch (e) {
  //     print("Error updating the address: $e");
  //   }
  // }

  @override
  Future<bool> validatezipCode(String zipCode) async {
    try {
      // Fetch all documents in the 'service_locations' collection
      final querySnapshot = await FirebaseFirestore.instance
          .collection('service_locations')
          .get();

      // Loop through documents to check for matching zipCode
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['zipCode'] == zipCode) {
          return true; // Zip code is valid
        }
      }

      // If no match found after checking all documents
      return false; // Zip code is not valid
    } catch (e) {
      print('Error validating zip code: $e');
      return false; // Return false if there's an error
    }
  }

  Future<String?> initPayment(
      {required String email, required double amount}) async {
    try {
      final response = await http.post(
        Uri.parse("https://api.stripe.com/v1/payment_intents"),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer ${stripeSecretKey}',
        },
        body: {
          'amount': _calculateAmount(amount),
          'currency': 'usd',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return jsonResponse['client_secret'];
      } else {
        print('Error: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print("An error occurred: $e");
    }
    return null; // Return null if payment initialization fails
  }

  String _calculateAmount(double amount) {
    return (amount * 100).toInt().toString(); // Convert to cents
  }

  @override
  Future<UserAddressModel?> fetchAddressById(String addressId) async {
    try {
      final addressDoc = await Globals.firestore
          .collection('users')
          .doc(Globals.userId)
          .collection('addresses')
          .doc(addressId)
          .get();

      if (addressDoc.exists) {
        // Convert Firestore document data to UserAddressModel
        return UserAddressModel.fromMap(
            addressDoc.data() as Map<String, dynamic>);
      } else {
        print("No address found for id: $addressId");
        return null; // Return null if no address is found
      }
    } catch (e) {
      print('Error fetching address: $e');
      return null; // Handle error gracefully
    }
  }

  Future<void> storeOrderConfirmationInDeliverySubcollections(
      String orderId,
      String userId,
      String userAddressId,
      double totalAmount,
      List<Map<String, dynamic>> items,
      bool express,
      Timestamp createdTime,
      String orderInstructions) async {
    try {
      // Prepare the items list
      List<Map<String, dynamic>> item = items
          .map((item) => {
                'productId': item['productId'],
                'quantity': item['quantity'],
                'price': item['price'],
              })
          .toList();

      // Step 1: Generate a unique document ID once
      String uniqueConfirmOrderId = Globals.firestore
          .collection('orders').doc().id;

      // Step 2: Fetch all users from Firestore
      QuerySnapshot querySnapshot = await Globals.firestore
          .collection('deliveryPartner')
          .where('isActive', isEqualTo: true)
          .get();

      // Step 3: Loop through all users to check if their role is 'Delivery'
      for (var doc in querySnapshot.docs) {
        UserModel user = UserModel.fromMap(doc.data() as Map<String, dynamic>);

        if (user.role == UserRole.Delivery) {
          // Step 4: Create a reference for the order confirmation in the 'Delivery' subcollection
          DocumentReference newOrderRef = FirebaseFirestore.instance
              .collection('deliveryPartner')
              .doc(user.userId)
              .collection('orders')
              .doc(uniqueConfirmOrderId); // Use the same ID for all users

          // Step 5: Create the order confirmation data
          OrderConfirmCollection orderConfirmation = OrderConfirmCollection(
            orderId: orderId,
            userId: userId,
            userAddressId: userAddressId,
            totalAmount: totalAmount,
            items: item,
            confirmOrderId: uniqueConfirmOrderId, // Use the same ID
            isExpress: express, createdAt: Timestamp.now(),
            updatedAt: Timestamp.now(), ordercreatedAt: createdTime,
            orderInstructions: orderInstructions,
          );

          // Convert the OrderConfirmCollection object to a map
          Map<String, dynamic> orderConfirmationMap = orderConfirmation.toMap();

          // Step 6: Save the order confirmation to the 'orders' subcollection of the Delivery user
          await newOrderRef.set(orderConfirmationMap);

          await notificationController.sendFCMMessageToDeliveryPartners("You have received new order", "Order ID: $orderId");
         

          print("Order confirmation added to Delivery user: ${user.userId}");
        }
      }

      print("Order confirmation stored in all Delivery users' subcollections.");
    } catch (e) {
      print("Error storing order confirmation: $e");
    }
  }
}
