import 'package:get/get.dart';

import '../data/models/cart_data_model.dart';
import '../data/models/cart_model.dart';

class CartGlobals {

  static var cartItems = <CartModel>[].obs;
  static var productCartData = <String, CartData>{}.obs;

}