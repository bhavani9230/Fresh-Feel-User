import '../models/order_model.dart';
import '../models/product_model.dart';
import '../models/user_address_model.dart';

abstract class OrderInterfaces {
  Stream<List<OrderModel>> fetchUserOrdersHistory();
  Future<UserAddressModel?> fetchUserAddressById(String addressId);
  Future<ProductModel?> getProductById(String productId);
  Future<OrderModel?> fetchSingleOrderFromFirebase(String orderId);
  Stream<List<OrderModel>> fetchOrderStatusStream(OrderStatus status);
  Future<bool> cancelOrder(String orderId, String userId);
  
}
