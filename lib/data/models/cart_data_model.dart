
import 'package:get/get.dart';

class CartData {
  var cartId = ''.obs;
  var cartItemQuantity = 1.obs;
  var cartItemPrice = 0.0.obs;
  var cartImageUrl = ''.obs;
  var isCartUpdated = true.obs;
  var isLoading = false.obs;
  var isCartProductChanged = false.obs;

  CartData({
    String cartId = '',
    int cartItemQuantity = 1,
    double cartItemPrice = 0.0,
    String cartImageUrl = '',
  }) {
    this.cartId.value = cartId;
    this.cartItemQuantity.value = cartItemQuantity;
    this.cartItemPrice.value = cartItemPrice;
    this.cartImageUrl.value = cartImageUrl;
  }

  CartData copyWith({
    String? cartId,
    int? cartItemQuantity,
    double? cartItemPrice,
    String? cartImageUrl,
    bool? isCartUpdated,
    bool? isCartProductChanged,
    bool? isLoading,
  }) {
    return CartData(
      cartId: cartId ?? this.cartId.value,
      cartItemQuantity: cartItemQuantity ?? this.cartItemQuantity.value,
      cartItemPrice: cartItemPrice ?? this.cartItemPrice.value,
      cartImageUrl: cartImageUrl ?? this.cartImageUrl.value,
    )..isCartUpdated.value = isCartUpdated ?? this.isCartUpdated.value
      ..isCartProductChanged.value = isCartProductChanged ?? this.isCartProductChanged.value
      ..isLoading.value = isLoading ?? this.isLoading.value;
  }
}
