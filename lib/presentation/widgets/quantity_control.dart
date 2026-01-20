import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/explore_card_controller.dart';
import '../../data/models/cart_data_model.dart';
import '../../data/models/product_model.dart';
import '../../globals/cart_globals.dart';

class QuantityControls extends StatelessWidget {
  final ProductModel product;
  final CartData cartData;
  final exploreCardController = Get.find<ExploreCardController>();

  QuantityControls({required this.product, required this.cartData});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: EdgeInsets.symmetric(
          horizontal: 8), // Add padding to prevent overflow
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Adjust spacing
        children: [
          SizedBox(
            width: 30, // Constrain the size of IconButton
            height: 30,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon:
                  Icon(Icons.remove, size: 20, color: AppColors.secondaryGreen),
              onPressed: () => exploreCardController
                  .decrementQuantity(cartData.cartId.value),
            ),
          ),
          Flexible(
            child: Obx(() {
              return Text(
                "${CartGlobals.productCartData[product.productId]!.cartItemQuantity.value}",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.secondaryGreen),
              );
            }),
          ),
          SizedBox(
            width: 30, // Constrain the size of IconButton
            height: 30,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.add, size: 20, color: AppColors.secondaryGreen),
              onPressed: () => exploreCardController
                  .incrementQuantity(cartData.cartId.value),
            ),
          ),
        ],
      ),
    );
  }
}
