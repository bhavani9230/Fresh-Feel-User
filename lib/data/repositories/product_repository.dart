import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/order_model.dart';
import 'package:vavfoods/data/models/query_model.dart';
import 'package:vavfoods/data/models/user_address_model.dart';
import 'package:vavfoods/data/models/wishlist_model.dart';

import '../interfaces/api_interface.dart';
import '../models/messages_model.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../models/ticket_model.dart';

class ProductRepository {
  final ApiInterface apiInterface;

  ProductRepository({required this.apiInterface});

  Future<List<CategoryModel>> fetchCategories() async {
    return await apiInterface.getCategories();
  }

  Future<List<ProductModel>> fetchProductsByCategory(String category) async {
    return await apiInterface.getProductsByCategory(category);
  }

  Future<ProductModel?> fetchSingleProductByCategory(String productId) async {
    return await apiInterface.fetchsingleProductFromFirebase(productId);
  }

  Future<List<ProductModel>> getAllProducts() async {
    return await apiInterface.getAllProducts();
  }

  Future<String> addItemToCart(CartModel cartModel) async {
    return await apiInterface.addItemToCart(cartModel);
  }

  Future<String> updateCartItem(String cartId, int quantity) async {
    return await apiInterface.updateCartItem(cartId, quantity);
  }

  Stream<List<ProductModel>> fetchWishlistItems() {
    return apiInterface.fetchWishlistItems();
  }

  Future<List<WishListModel>> addItemToWishlist(String productId) async {
    return await apiInterface.addItemToWishlist(productId);
  }

  Future<List<CartModel>> fetchCartItems() async {
    return await apiInterface.fetchCartItems();
  }

  Future<String> removeItemFromWishlist(String wishlistId) async {
    return await apiInterface.removeItemFromWishlist(wishlistId);
  }

  Future<ProductModel?> getWishlistDetailsByProductById(
      String productId) async {
    return await apiInterface.getWishlistDetailsByProductById(productId);
  }

  Future<List<String>> checkStock() async {
    return await apiInterface.checkStock();
  }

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
      String deliveryInstructions) async {
    return await apiInterface.saveOrder(
        userId,
        cartItems,
        address,
        totalAmount,
        deliveryTip,
        taxeAmount,
        cartAmount,
        deliveryHandling,
        expressDelivery,
        isExpressDelivery,
        deliveryInstructions);
  }

  Stream<List<OrderModel>> fetchUserOrders(String userId) {
    return apiInterface.fetchUserOrders(userId);
  }

  Future<String> removeItemFromCart(String cartId) async {
    return await apiInterface.removeItemFromCart(cartId);
  }

  Future<String> addRating(
      String productId, String userId, double rating) async {
    return await apiInterface.addRating(productId, userId, rating);
  }

  Future<String> addReview(
      String productId, String userId, String review) async {
    return await apiInterface.addReview(productId, userId, review);
  }

  Future<Map<String, dynamic>> fetchProductRating(String productId) async {
    return await apiInterface.fetchProductRating(productId);
  }

  Future<List<Map<String, dynamic>>> fetchAllReviews(String productId) async {
    return await apiInterface.fetchAllReviews(productId);
  }

  Future<void> incrementProductQuantity(
      String productId, int newQuantity) async {
    return await apiInterface.incrementProductQuantity(productId, newQuantity);
  }

  Future<void> decrementProductQuantity(
      String productId, int newQuantity) async {
    return await apiInterface.decrementProductQuantity(productId, newQuantity);
  }

  Future<String?> getCategoryIdByName(String categoryName) async {
    return await apiInterface.getCategoryIdByName(categoryName);
  }

  Future<List<QueryModel>> fetchDefaultQueries() async {
    return await apiInterface.fetchDefaultQueries();
  }

  Future<String> postTicket(TicketModel ticket, List<XFile> images) async {
    return await apiInterface.postTicket(ticket, images);
  }

  Future<List<TicketModel>> fetchTicketsByUserId(String userId) async {
    return await apiInterface.fetchTicketsByUserId(userId);
  }

  Stream<List<MessageModel>> getConversationStream(String ticketId) {
    return apiInterface.getConversationStream(ticketId);
  }

  Future<bool> isConversationExists(String ticketId) async {
    return await apiInterface.isConversationExists(ticketId);
  }

  Future<void> sendMessage(String ticketId, MessageModel message) {
    return apiInterface.sendMessage(ticketId, message);
  }

  Future<Map<String, dynamic>> createPaymentIntent(
      String email, double amount) async {
    return await apiInterface.createPaymentIntent(email, amount);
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
      // Assuming apiInterface.addAddress returns a boolean or throws an error if it fails
      bool result = await apiInterface.addAddress(
        zipCode,
        // country,
        state,
        // district,
        city,
        street,
        platNo,
        location,
        contactNo,
        landmark,
      );

      if (result) {
        return true; // Success message
      } else {
        return false; // Error message
      }
    } catch (e) {
      // Handle any errors that may occur
      return false; // Return the error message
    }
  }

  Future<List<UserAddressModel>> fetchUserAddresses(String userId) async {
    return await apiInterface.fetchUserAddresses(userId);
  }

  Future<void> deleteUserAddress(String addressId, String userId) async {
    return await apiInterface.deleteUserAddress(addressId, userId);
  }

  Future<void> updateAddress(
      UserAddressModel addressModel, String userId) async {
    return await apiInterface.updateAddress(addressModel, userId);
  }

  Future<UserAddressModel?> fetchAddressById(String addressId) async {
    return await apiInterface.fetchAddressById(addressId);
  }

  Future<bool> validatezipCode(String zipCode) async {
    return await apiInterface.validatezipCode(zipCode);
  }

  Future<String?> initPayment(
      {required String email, required double amount}) async {
    return await apiInterface.initPayment(email: email, amount: amount);
  }
}
