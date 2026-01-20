import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/home_controller.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/quantity_control.dart';
import 'package:vavfoods/routes/routes.dart';

import '../../constants/app_colors.dart';
import '../../data/models/cart_data_model.dart';
import '../../globals/cart_globals.dart';

class OfferCard extends StatefulWidget {
  final ProductModel product;

  OfferCard({
    required this.product,
    Key? key,
  }) : super(key: key);

  @override
  State<OfferCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<OfferCard> {
  final exploreCardController = Get.find<ExploreCardController>();
  final cartController = Get.find<CartController>();
  final productController = Get.find<ProductController>();

  @override
  void dispose() {
    super.dispose();
    updateToBackend();
  }

  updateToBackend() {
    // Sync updated cart items before the controller is disposed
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

  @override
  Widget build(BuildContext context) {
    // Only proceed if the product has a discount applied
    if (widget.product.productDiscount <= 0) {
      return SizedBox(); // Do not display anything for products without discount
    }

    final cartData =
        CartGlobals.productCartData[widget.product.productId] ?? CartData();
    exploreCardController.initializeProduct(widget.product.productId);

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[200]!, width: 0.8)),
            child: Card(
              elevation: 0,
              color: AppColors.background,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      productController.productId = widget.product.productId;
                      productController
                          .fetchSingleProductById(widget.product.productId);
                      Get.toNamed(Routes.productdetails,
                          arguments: widget.product);
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product image with discount badge
                        Center(
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl: widget.product.coverImg,
                                  height: 96.0,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              if (widget.product.productDiscount > 0)
                                Positioned(
                                  top: 2,
                                  left: 2,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryGreen,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      '${widget.product.productDiscount}% OFF',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        HeadText(
                          text: widget.product.productName,
                          textColor: AppColors.primaryBlack,
                          textWeight: FontWeight.w700,
                          textSize: 14.0,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product category
                      ParaText(
                        text: widget.product.categoryName,
                        textColor: AppColors.secondaryBlack,
                        textSize: 14,
                        textWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: widget.product.productDiscount >= 1
                                ? Row(
                                    children: [
                                      HeadText(
                                        isTextOverflow: false,
                                        text:
                                            '\$${(widget.product.productPrice - widget.product.productDiscount).toStringAsFixed(2)}', // Price after discount
                                        textColor: AppColors.primaryBlack,
                                        textSize: 14,
                                        textWeight: FontWeight.w600,
                                      ),
                                      const SizedBox(
                                          width: 8), // Spacing between prices
                                      Text(
                                        '\$${widget.product.productPrice.toStringAsFixed(2)}', // Original price
                                        style: TextStyle(
                                          color: Colors
                                              .grey, // Grey color for strikethrough text
                                          fontSize: 12,
                                          decoration: TextDecoration
                                              .lineThrough, // Strikethrough
                                        ),
                                      ),
                                    ],
                                  )
                                : HeadText(
                                    isTextOverflow: false,
                                    text: '\$${widget.product.productPrice}',
                                    textColor: AppColors.primaryBlack,
                                    textSize: 14,
                                    textWeight: FontWeight.w600,
                                  ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Material(
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(6),
                          child: widget.product.stockQuantity < 1
                              ? GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                'We will surely notify when the stock is available')));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Container(
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4.0),
                                          child: HeadText(
                                            text: "Notify Me",
                                            textSize: 14,
                                            textWeight: FontWeight.normal,
                                            textColor: AppColors.secondaryGreen,
                                          ),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: AppColors.secondaryGreen,
                                              width: 1.0),
                                          borderRadius:
                                              BorderRadius.circular(6)),
                                    ),
                                  ),
                                )
                              : Obx(() {
                                  final cartData = CartGlobals.productCartData[
                                      widget.product.productId];

                                  return GestureDetector(
                                    onTap: (cartData?.isLoading?.value ?? false)
                                        ? null
                                        : () async {
                                            if (cartData == null ||
                                                cartData.cartId.value.isEmpty) {
                                              await updateToBackend();
                                              await exploreCardController
                                                  .addItemToCart(
                                                CartModel(
                                                  cartId: '',
                                                  userId: Globals.userId!,
                                                  createdAt: Timestamp.now(),
                                                  updatedAt: Timestamp.now(),
                                                  productId:
                                                      widget.product.productId,
                                                  quantity: 1.obs,
                                                  price: widget
                                                      .product.productPrice,
                                                  productImg:
                                                      widget.product.coverImg,
                                                  productQuantity: widget
                                                      .product.productQuantity,
                                                  productname: widget
                                                      .product.productName,
                                                ),
                                              );
                                            }
                                          },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: AppColors.secondaryGreen),
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          color: AppColors.background,
                                        ),
                                        child: (cartData?.isLoading?.value ??
                                                false)
                                            ? CupertinoActivityIndicator(
                                                color: AppColors.secondaryGreen,
                                              )
                                            : (cartData == null ||
                                                    cartData
                                                        .cartId.value.isEmpty)
                                                ? Center(
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 4.0),
                                                      child: Text("ADD",
                                                          style: TextStyle(
                                                              color: AppColors
                                                                  .primaryGreen,
                                                              fontSize: 14)),
                                                    ),
                                                  )
                                                : QuantityControls(
                                                    product: widget.product,
                                                    cartData: cartData),
                                      ),
                                    ),
                                  );
                                }),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
