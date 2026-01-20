import '../interfaces/order_interfaces.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';
import '../models/user_address_model.dart';

class OrdersRepository {
  final OrderInterfaces interfaces;
  OrdersRepository({
    required this.interfaces,
  });

  Stream<List<OrderModel>> fetchUserOrdersHistory() {
    return interfaces.fetchUserOrdersHistory();
  }

  Future<UserAddressModel?> fetchUserAddressById(String addressId) async {
    return await interfaces.fetchUserAddressById(addressId);
  }

  Future<ProductModel?> getProductById(String productId) async {
    return await interfaces.getProductById(productId);
  }

  Future<OrderModel?> fetchSingleOrderFromFirebase(String orderId) async {
    return await interfaces.fetchSingleOrderFromFirebase(orderId);
  }

  Stream<List<OrderModel>> fetchOrderStatusStream(OrderStatus status)  {
    return  interfaces.fetchOrderStatusStream(status);
  }
   Future<bool> cancelOrder(String orderId, String userId) async {
    return await interfaces.cancelOrder(orderId, userId);
   }
   
}
