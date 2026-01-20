import 'package:image_picker/image_picker.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/order_model.dart';
import 'package:vavfoods/data/models/query_model.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/data/models/wishlist_model.dart';

import '../models/category_model.dart';
import '../models/messages_model.dart';
import '../models/product_model.dart';
import '../models/user_address_model.dart';

abstract class ApiInterface {
  Future<List<CategoryModel>> getCategories();
  Future<List<ProductModel>> getProductsByCategory(String category);
  Future<List<ProductModel>> getAllProducts();
  Future<List<CartModel>> fetchCartItems();
  Future<String> addItemToCart(CartModel cartModel);
  Future<String> updateCartItem(String cartId, int quantity);
  //wishlist
  Stream<List<ProductModel>> fetchWishlistItems();
  Future<List<WishListModel>> addItemToWishlist(String productId);
  Future<ProductModel?> getWishlistDetailsByProductById(String productId);
  Future<String> removeItemFromWishlist(String wishlistId);

  Future<List<String>> checkStock();
//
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
      String deliveryInstructions);
  //orders with rating
  Stream<List<OrderModel>> fetchUserOrders(String userId);
  Future<UserAddressModel?> fetchAddressById(String addressId);
  Future<String> removeItemFromCart(String cartId);
  Future<String> addRating(String productId, String userId, double rating);
  Future<String> addReview(String productId, String userId, String review);
  Future<Map<String, dynamic>> fetchProductRating(String productId);
  Future<List<Map<String, dynamic>>> fetchAllReviews(String productId);
  //
  Future<ProductModel?> fetchsingleProductFromFirebase(String productId);
  Future<void> incrementProductQuantity(String productId, int newQuantity);
  Future<void> decrementProductQuantity(String productId, int newQuantity);
  Future<String?> getCategoryIdByName(String categoryName);

  //Support
  Future<List<QueryModel>> fetchDefaultQueries();
  Future<String> postTicket(TicketModel ticket, List<XFile> images);
  Future<List<TicketModel>> fetchTicketsByUserId(String userId);
  Stream<List<MessageModel>> getConversationStream(String ticketId);
  Future<void> sendMessage(String ticketId, MessageModel message);
  Future<bool> isConversationExists(String ticketId);

  Future<Map<String, dynamic>> createPaymentIntent(String email, double amount);
  Future<bool> addAddress(
      String zipCode,
      // String country,
      String state,
      String city,
      String street,
      String platNo,
      AddressLocation location,
      String contactNo,
      String landmark);
  Future<List<UserAddressModel>> fetchUserAddresses(String userId);
  Future<void> deleteUserAddress(String addressId, String userId);
  Future<void> updateAddress(UserAddressModel addressModel, String userId);
  Future<bool> validatezipCode(String zipCode);
  Future<String?> initPayment({required String email, required double amount});
}
