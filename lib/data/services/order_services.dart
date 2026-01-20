import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vavfoods/data/models/confirmOrder_model.dart';
import 'package:vavfoods/data/models/user_model.dart';
import '../../globals/globals.dart';
import '../interfaces/order_interfaces.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';
import '../models/user_address_model.dart';

class OrderServices implements OrderInterfaces {
  @override
  /*  Stream<List<OrderModel>> fetchUserOrdersHistory() {
    String? userId = Globals.userId;
    if (userId == null) {
      print("Current user doesn't exist");
      return Stream.value([]); // Return an empty stream if no user is logged in
    }

    return Globals.firestore
        .collection('users')
        .doc(userId)
        .collection('userOrders')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        var data = doc.data() as Map<String, dynamic>;
        return OrderModel.fromMap(data);
      }).toList();
    }).handleError((e) {
      print("Error in fetching the orders: $e");
      return [];
    });
  } */
  Stream<List<OrderModel>> fetchUserOrdersHistory() {
    String? userId = Globals.userId;

    if (userId == null) {
      print("Current user doesn't exist");
      return Stream.value([]); // Return an empty stream if no user is logged in
    }

    return Globals.firestore
        .collection('users')
        .doc(userId)
        .collection('userOrders')
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map<OrderModel>((doc) {
        var data = doc.data() as Map<String, dynamic>;
        return OrderModel.fromMap(data);
      }).toList();
    }).handleError((e) {
      print("Error in fetching the orders stream: $e");
      return []; // Return an empty list if an error occurs
    });
  }

  @override
  Future<UserAddressModel?> fetchUserAddressById(String addressId) async {
    String? userId = Globals.userId;
    if (userId == null) {
      print("Current address doesn't exist");
      return null;
    }

    try {
      DocumentSnapshot addressDoc = await Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .doc(addressId)
          .get();

      if (addressDoc.exists) {
        var data = addressDoc.data() as Map<String, dynamic>?;
        if (data != null) {
          return UserAddressModel.fromMap(data);
        }
      }
    } catch (e) {
      print("Error in fetching the user Address: $e");
    }
    return null;
  }

  @override
  Future<ProductModel?> getProductById(String productId) async {
    try {
      DocumentSnapshot productDoc =
          await Globals.firestore.collection('products').doc(productId).get();
      if (productDoc.exists) {
        var data = productDoc.data() as Map<String, dynamic>?;
        if (data != null) {
          return ProductModel.fromMap(data);
        }
      }
    } catch (e) {
      print("Error fetching products: $e");
    }
    return null;
  }

  @override
  Future<OrderModel?> fetchSingleOrderFromFirebase(String orderId) async {
    final String? userId = Globals.userId;

    if (userId == null) {
      print("Error: User ID is null. Unable to fetch order.");
      return null;
    }

    try {
      DocumentSnapshot<Map<String, dynamic>> orderDoc = await Globals.firestore
          .collection("users")
          .doc(userId)
          .collection("userOrders")
          .doc(orderId)
          .get();

      if (orderDoc.exists && orderDoc.data() != null) {
        return OrderModel.fromMap(orderDoc.data()!);
      } else {
        print("Order with ID $orderId not found for user $userId.");
      }
    } catch (e) {
      print("Error fetching single order with ID $orderId: $e");
    }

    return null;
  }

  @override
  Stream<List<OrderModel>> fetchOrderStatusStream(OrderStatus status) {
    final String? userId = Globals.userId;

    if (userId == null) {
      print("Error: User ID is null. Unable to fetch orders.");
      return Stream.value([]); // Return an empty stream
    }

    try {
      return Globals.firestore
          .collection("users")
          .doc(userId)
          .collection("userOrders")
          .where(
            "orderStatus",
            isEqualTo:
                status.toString().split('.').last, // Filter by order status
          )
          .snapshots()
          .map((querySnapshot) {
        return querySnapshot.docs.map((doc) {
          var data = doc.data() as Map<String, dynamic>;
          return OrderModel.fromMap(data);
        }).toList();
      });
    } catch (e) {
      print("Error fetching orders by status: $e");
      return Stream.value([]); // Return an empty stream on error
    }
  }

  @override
  Future<bool> cancelOrder(String orderId, String userId) async {
    try {
      DocumentReference userOrderRef = Globals.firestore
          .collection('users')
          .doc(userId)
          .collection('userOrders')
          .doc(orderId);
      await userOrderRef.update({
        'orderStatus': OrderStatus.cancelled.toString().split('.').last,
        'updatedAt': FieldValue.serverTimestamp()
      });
      return true;
    } catch (e) {
      return false;
    }
  }
}
