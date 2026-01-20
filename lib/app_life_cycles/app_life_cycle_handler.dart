import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';

import '../globals/cart_globals.dart';

class AppLifecycleHandler with WidgetsBindingObserver {

  final exploreCardController = Get.find<ExploreCardController>();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if(CartGlobals.productCartData.isNotEmpty) {
        for (var entry in CartGlobals.productCartData.entries) {
          final cartData = entry.value;
          if (cartData.isCartProductChanged.value) {
            exploreCardController.updateItemToCart(
              cartData.cartId.value,
            );
            cartData.isCartUpdated(true);
          }
        }
      }
    }
  }
}