import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/address_controller.dart';

import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/orders_controller.dart';

import 'package:vavfoods/data/models/cart_model.dart';

import 'package:vavfoods/globals/cart_globals.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/textfield.dart';
import 'package:vavfoods/presentation/widgets/tip_container.dart';
import 'package:vavfoods/routes/routes.dart';
import '../myaddress/service_bottomsheet.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen>
    with SingleTickerProviderStateMixin {
  final cartController = Get.find<CartControllerForCartScreen>();
  final orderController = Get.find<OrdersController>();
  final addressController = Get.find<AddLocationController>();

  final exploreCartController = Get.find<ExploreCardController>();
  ValueNotifier<bool> isExpanded = ValueNotifier<bool>(false);
  var isBillExpanded = false.obs;
  RxBool isDeliveryExpanded = false.obs;

  // int count = 0;
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();

    for (var entry in CartGlobals.productCartData.entries) {
      final cartData = entry.value;
      if (cartData.isCartProductChanged.value) {
        exploreCartController.updateItemToCart(
          cartData.cartId.value,
        );
        cartData.isCartUpdated(true);
      }
    }

    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    exploreCartController.fetchFruitsVeggies();
    cartController.loadSelectedAddress();

    return Obx(() => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          // leading: IconButton(
          //     onPressed: () {
          //       Get.toNamed(Routes.tab);
          //     },
          //     icon: const Icon(Icons.chevron_left)),
          // automaticallyImplyLeading: false,
          backgroundColor: AppColors.background,

          title: Center(
            child: HeadText(
              text: 'My Cart',
              textColor: AppColors.primaryBlack,
              textWeight: FontWeight.w700,
              textSize: 18,
            ),
          ),
        ),
        body: CartGlobals.cartItems.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                        width: 300,
                        height: 400,
                        child: Image.asset(
                          "assets/images/no_orders.jpeg",
                          fit: BoxFit.contain,
                        )),
                    HeadText(
                      text: "Your Cart is Empty",
                      textColor: AppColors.primaryBlack,
                      textWeight: FontWeight.w900,
                      textSize: 30,
                    ),
                    HeadText(
                      text:
                          "Your cart is empty—let's fill it with\n everything you need!",
                      textColor: AppColors.secondaryBlack,
                      textWeight: FontWeight.w500,
                      textSize: 16,
                      textHeight: 21,
                      isTextOverflow: false,
                      textAlign: TextAlign.center,
                    ),
                    // InkWellButton(text: "Start Shopping ", onPressed: () {

                    // })
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    Expanded(
                      child: SizedBox(
                        // height: MediaQuery.of(context).size.height * 0.635,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                          color: AppColors.secondaryBackground),
                                      gradient: LinearGradient(
                                        colors: [
                                          // Start color
                                          AppColors.secondaryGreen, // End color
                                          AppColors.primaryGreen
                                        ],
                                        begin: Alignment
                                            .topLeft, // Gradient starts from the top left
                                        end: Alignment
                                            .bottomRight, // Gradient ends at the bottom right
                                      ),
                                    ),
                                    child: const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: HeadText(
                                        text:
                                            "Get free Delivery on your first order. Save upto \$${60}!",
                                        textColor: Colors.white,
                                      ),
                                    )),
                                const SizedBox(
                                  height: 30,
                                ),
                                container(
                                  context,
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: CartGlobals.cartItems
                                        .length, // Assuming 4 identical items
                                    itemBuilder: (context, index) {
                                      final item = CartGlobals.cartItems[index];
                                      final productId = item.productId;
                                      exploreCartController
                                          .initializeProduct(productId);
                                      return GestureDetector(
                                        onTap: () {
                                          Get.toNamed(Routes.productdetails,
                                              arguments: {
                                                'cart_product': item.productId
                                              });
                                        },
                                        child: ListTile(
                                          leading: SizedBox(
                                            width: 50,
                                            height: 70,
                                            child: Image.network(
                                              item.productImg,
                                              // product!.coverImg, // Image asset

                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          title: HeadText(
                                            text: item.productname,
                                            textColor: AppColors.primaryBlack,
                                            textWeight: FontWeight.w800,
                                            textSize: 12,
                                            isTextOverflow: false,
                                            maxLines: 2,
                                          ),
                                          subtitle: HeadText(
                                              isTextOverflow: false,
                                              text:
                                                  '${item.productQuantity} , ${item.price.toStringAsFixed(2)}'),
                                          trailing: Container(
                                            // width: MediaQuery.of(context)
                                            //     .size
                                            //     .width,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                SizedBox(
                                                  width: 160,
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          exploreCartController
                                                              .decrementQuantity(
                                                                  item.cartId);
                                                        },
                                                        child: Container(
                                                          width: 26,
                                                          height: 26,
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                              border: Border.all(
                                                                  color: AppColors
                                                                      .primaryGreen)),
                                                          child: Icon(
                                                            size: 16,
                                                            Icons.remove,
                                                            color: AppColors
                                                                .primaryGreen,
                                                          ),
                                                        ),
                                                      ),

                                                      Obx(
                                                        () => SizedBox(
                                                          width: 28,
                                                          child: ParaText(
                                                            textAlign: TextAlign
                                                                .center,
                                                            text:
                                                                '${CartGlobals.productCartData[productId]?.cartItemQuantity.value ?? 0}',
                                                            textSize: 11.62,
                                                            textWeight:
                                                                FontWeight.w600,
                                                            textColor: AppColors
                                                                .primaryBlack,
                                                            isTextOverflow:
                                                                true,
                                                            maxLines: 2,
                                                          ),
                                                        ),
                                                      ), //DISPLAY QUANTITY

                                                      InkWell(
                                                        onTap: () {
                                                          exploreCartController
                                                              .incrementQuantity(
                                                                  item.cartId);
                                                        },
                                                        child: Container(
                                                          width: 26,
                                                          height: 26,
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                              border: Border.all(
                                                                  color: AppColors
                                                                      .primaryGreen)),
                                                          child: Icon(
                                                            size: 16,
                                                            Icons.add,
                                                            color: AppColors
                                                                .primaryGreen,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 10.0,
                                                      ),
                                                      Container(
                                                        child: HeadText(
                                                          text:
                                                              '\$${item.price * CartGlobals.productCartData[productId]!.cartItemQuantity.value}',
                                                          textColor: AppColors
                                                              .primaryBlack,
                                                          textWeight:
                                                              FontWeight.w600,
                                                          textSize: 12,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 20.0,
                                                      ),
                                                      // IconButton(
                                                      //     onPressed: () {
                                                      //       cartController
                                                      //           .removeItemFromCart(item.cartId);
                                                      //     },
                                                      //     icon: Icon(
                                                      //       Icons.delete_outline_outlined,
                                                      //       color: AppColors.secondaryBlack,
                                                      //     )),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                                InkWell(
                                    onTap: () {
                                      Get.to(() => MainTabScreen(
                                            initialTab: 1,
                                          ));
                                    },
                                    child: container(
                                      context,
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const HeadText(
                                              text: "Missed Something? ",
                                              textWeight: FontWeight.w900,
                                              textSize: 12,
                                            ),
                                            HeadText(
                                              text: "Add more items",
                                              textColor: AppColors.redColor,
                                              textSize: 12,
                                              textWeight: FontWeight.w900,
                                            )
                                          ],
                                        ),
                                      ),
                                    )),
                                const SizedBox(
                                  height: 20,
                                ),
                                HeadText(
                                  text: "Your Last minute add-ons",
                                  textColor: AppColors.primaryBlack,
                                  textWeight: FontWeight.w800,
                                  textSize: 16,
                                ),
                                const SizedBox(height: 20),
                                container(
                                  context,
                                  DefaultTabController(
                                    length: 2,
                                    child: Column(
                                      children: [
                                        TabBar(
                                          controller: _tabController,
                                          labelColor: AppColors.primaryGreen,
                                          unselectedLabelColor:
                                              AppColors.secondaryGreen,
                                          tabs: const [
                                            Tab(text: "Buy Fruits"),
                                            Tab(text: "Buy Veggies"),
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        SizedBox(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.22,
                                          child: TabBarView(
                                            controller: _tabController,
                                            children: [
                                              buildHorizontalListForFruits(), // Fruits List
                                              buildHorizontalListForVeggies(), // Veggies List
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                container(
                                  context,
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                                content: Text(
                                                    'Sorry for the inconvenience, Currently no coupons are accepting.')));
                                      },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/coupon.jpeg',
                                                height: 20,
                                                width: 16,
                                              ),
                                              const SizedBox(
                                                width: 20,
                                              ),
                                              HeadText(
                                                text: 'Apply Coupon',
                                                textColor:
                                                    AppColors.primaryBlack,
                                                textWeight: FontWeight.w700,
                                                textSize: 14,
                                              ),
                                            ],
                                          ),
                                          Container(
                                              height: 20.16,
                                              width: 20.16,
                                              decoration: BoxDecoration(
                                                  color:
                                                      AppColors.secondaryBlack,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          36)),
                                              child: InkWell(
                                                onTap: () {
                                                  CustomToast.showError(
                                                      'No coupons available');
                                                },
                                                child: Icon(
                                                  size: 20,
                                                  Icons.chevron_right,
                                                  color: AppColors.background,
                                                ),
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                HeadText(
                                  text: "Express Gratitude with Tip",
                                  textColor: AppColors.primaryBlack,
                                  textSize: 16,
                                  textWeight: FontWeight.w800,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                container(
                                  context,
                                  Column(
                                    children: [
                                      // Row(
                                      //   mainAxisAlignment:
                                      //       MainAxisAlignment.spaceBetween,
                                      //   children: [
                                      //     SizedBox(
                                      //         width: MediaQuery.of(context)
                                      //                 .size
                                      //                 .width *
                                      //             0.6,
                                      //         child: ParaText(
                                      //           text:
                                      //               "Want to say thanks to your Delivery partner, make them feel happy.",
                                      //           maxLines: 5,
                                      //           isTextOverflow: false,
                                      //           textSize: 12,
                                      //           textColor:
                                      //               AppColors.primaryBlack,
                                      //         )),
                                      //     const SizedBox(
                                      //       height: 20,
                                      //     ),
                                      //     Container(
                                      //       height: 60,
                                      //       width: MediaQuery.of(context)
                                      //               .size
                                      //               .width *
                                      //           0.2,
                                      //       decoration: BoxDecoration(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5),
                                      //           image: const DecorationImage(
                                      //               image: AssetImage(
                                      //                   "assets/images/OnBoard 1.jpg"),
                                      //               fit: BoxFit.cover)),
                                      //     )
                                      //   ],
                                      // ),
                                      // const SizedBox(
                                      //   height: 20,
                                      // ),
                                      TipSelectionWidget(
                                        exploreCardController:
                                            exploreCartController,
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),
                                HeadText(
                                  text: "Delivery Method",
                                  textColor: AppColors.primaryBlack,
                                  textSize: 16,
                                  textWeight: FontWeight.w800,
                                ),
                                const SizedBox(height: 20),
                                container(
                                  context,
                                  ExpansionTile(
                                    key:
                                        GlobalKey(), // Reset the state when the widget rebuilds
                                    shape:
                                        Border.all(color: Colors.transparent),
                                    leading: Image.asset(
                                      'assets/images/delivery.jpeg',
                                      width: 24,
                                      height: 24,
                                    ),
                                    title: HeadText(
                                      text: 'Delivery',
                                      textColor: AppColors.primaryBlack,
                                      textSize: 17,
                                      textWeight: FontWeight.w600,
                                    ),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize
                                          .min, // Wrap content tightly
                                      children: [
                                        ParaText(
                                          text: 'Select Method',
                                          textColor: AppColors.secondaryBlack,
                                          textSize: 15,
                                          textWeight: FontWeight.w500,
                                        ),
                                        const SizedBox(
                                            width:
                                                8), // Space between text and icon
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          color: AppColors.secondaryBlack,
                                        ),
                                      ],
                                    ),
                                    initiallyExpanded: false,
                                    onExpansionChanged: (bool expanded) {
                                      isExpanded.value = expanded;
                                    },
                                    children: [
                                      ListTile(
                                        title: const ParaText(
                                          text: "Express Delivery",
                                          textSize: 14,
                                        ),
                                        subtitle: const ParaText(
                                            text: "Delivery within 30 min"),
                                        trailing: Wrap(
                                          children: [
                                            ParaText(
                                                text:
                                                    "\$ ${30?.toStringAsFixed(2)} "),
                                            ParaText(
                                                text: exploreCartController
                                                            .expressDelivery
                                                            .value !=
                                                        0.0
                                                    ? "Applied"
                                                    : 'Apply')
                                          ],
                                        ),
                                        onTap: () {
                                          exploreCartController
                                              .updateProductDeliveryFee(
                                                  "Express");
                                          isExpanded.value =
                                              false; // Collapse the ExpansionTile
                                        },
                                      ),
                                      ListTile(
                                        title: const ParaText(
                                            text: "Standard Delivery"),
                                        subtitle: const ParaText(
                                            text: "Deliver within 24 hrs"),
                                        trailing: Wrap(
                                          children: [
                                            ParaText(
                                                text: exploreCartController
                                                            .expressDelivery
                                                            .value ==
                                                        0.0
                                                    ? "Applied"
                                                    : 'Apply')
                                          ],
                                        ),
                                        onTap: () {
                                          exploreCartController
                                              .updateProductDeliveryFee(
                                                  "Standard");
                                          isExpanded.value =
                                              false; // Collapse the ExpansionTile
                                        },
                                      ),
                                    ],
                                  ),
                                  // ExpansionTile(
                                  //   shape:
                                  //       Border.all(color: Colors.transparent),
                                  //   leading: Image.asset(
                                  //     'assets/images/delivery.jpeg',
                                  //     width: 24,
                                  //     height: 24,
                                  //   ),
                                  //   title: HeadText(
                                  //     text: 'Delivery',
                                  //     textColor: AppColors.primaryBlack,
                                  //     textSize: 17,
                                  //     textWeight: FontWeight.w600,
                                  //   ),
                                  //   trailing: Row(
                                  //     mainAxisSize: MainAxisSize
                                  //         .min, // Wrap content tightly
                                  //     children: [
                                  //       ParaText(
                                  //         text: 'Select Method',
                                  //         textColor: AppColors.secondaryBlack,
                                  //         textSize: 15,
                                  //         textWeight: FontWeight.w500,
                                  //       ),
                                  //       const SizedBox(
                                  //           width:
                                  //               8), // Space between text and icon
                                  //       Icon(
                                  //         Icons.keyboard_arrow_down,
                                  //         color: AppColors.secondaryBlack,
                                  //       ),
                                  //     ],
                                  //   ),
                                  //   children: [
                                  //     ListTile(
                                  //       title: const ParaText(
                                  //         text: "Express Delivery",
                                  //         textSize: 14,
                                  //       ),
                                  //       subtitle: const ParaText(
                                  //           text: "Deliver within 30 min"),
                                  //       trailing: Wrap(
                                  //         children: [
                                  //           ParaText(text: "\$ ${30} "),
                                  //           ParaText(
                                  //               text: exploreCartController
                                  //                           .expressDelivery
                                  //                           .value !=
                                  //                       0.0
                                  //                   ? "Applied"
                                  //                   : 'Apply')
                                  //         ],
                                  //       ),
                                  //       onTap: () {
                                  //         exploreCartController
                                  //             .updateProductDeliveryFee(
                                  //                 "Express");
                                  //       },
                                  //     ),
                                  //     ListTile(
                                  //       title: const ParaText(
                                  //           text: "Standard Delivery"),
                                  //       subtitle: const ParaText(
                                  //           text: "Deliver within 24 hrs"),
                                  //       trailing: Wrap(
                                  //         children: [
                                  //           ParaText(
                                  //               text: exploreCartController
                                  //                           .expressDelivery
                                  //                           .value ==
                                  //                       0.0
                                  //                   ? "Applied"
                                  //                   : 'Apply')
                                  //         ],
                                  //       ),
                                  //       onTap: () {
                                  //         exploreCartController
                                  //             .updateProductDeliveryFee(
                                  //                 "Standard");
                                  //       },
                                  //     ),
                                  //   ],
                                  // ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                container(
                                    context,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            HeadText(
                                              text: 'Your Bill',
                                              textColor: AppColors.primaryBlack,
                                              textWeight: FontWeight.w700,
                                              textSize: 16.8,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                isBillExpanded.toggle();
                                              },
                                              child: Icon(
                                                isBillExpanded.value
                                                    ? Icons.expand_less
                                                    : Icons.expand_more,
                                                color: AppColors.primaryBlack,
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (isBillExpanded.value) ...[
                                          Divider(
                                              color: AppColors.primaryBlack),
                                          amountRow(
                                            context,
                                            'Cart',
                                            '\$ ${(exploreCartController.totalAmount - exploreCartController.totalTip.value - exploreCartController.expressDelivery.value).toStringAsFixed(2)}',
                                          ),
                                          const SizedBox(height: 8),
                                          amountRow(
                                            context,
                                            'Packing & Handling',
                                            '\$${(cartController.deliveryHandling).toStringAsFixed(2)}',
                                          ),
                                          const SizedBox(height: 8),
                                          if (exploreCartController
                                                  .totalTip.value !=
                                              0.0)
                                            amountRow(
                                              context,
                                              'Tip',
                                              '\$ ${(exploreCartController.totalTip).toStringAsFixed(2)}',
                                            ),
                                          const SizedBox(height: 8),
                                          if (exploreCartController
                                                  .expressDelivery.value !=
                                              0.0)
                                            amountRow(
                                              context,
                                              'Express Delivery',
                                              '\$ ${(exploreCartController.expressDelivery).toStringAsFixed(2)}',
                                            ),
                                          // const SizedBox(height: 8),
                                          if (exploreCartController
                                                  .expressDelivery.value ==
                                              0.0)
                                            amountRow(
                                              context,
                                              'Standard Delivery',
                                              '\$ 0.0',
                                            ),
                                          const SizedBox(height: 8),
                                        ],
                                        if (!isBillExpanded.value)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12.0),
                                            child: Divider(
                                                color: Colors.grey[300],
                                                thickness: 0.7),
                                          ),
                                        amountRow(
                                          context,
                                          'TOTAL',
                                          '\$${exploreCartController.totalAmount.toStringAsFixed(2)}',
                                        ),
                                      ],
                                    )),
                                const SizedBox(height: 20),
                                HeadText(
                                  text: "Delivery Instruction",
                                  textColor: AppColors.primaryBlack,
                                  textSize: 16,
                                  textWeight: FontWeight.w800,
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Row(
                                            children: [
                                              Icon(Icons.call_outlined),
                                              SizedBox(width: 20),
                                              HeadText(
                                                text: 'Call when you arrive',
                                                textHeight: 14,
                                                textSize: 14,
                                                textWeight: FontWeight.w500,
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Checkbox(
                                              activeColor:
                                                  AppColors.primaryGreen,
                                              value: cartController
                                                  .isCallWhenArrive.value,
                                              onChanged: (value) =>
                                                  cartController
                                                      .toggleCallWhenArrive(),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Row(
                                            children: [
                                              Icon(Icons
                                                  .door_front_door_outlined),
                                              SizedBox(width: 20),
                                              HeadText(
                                                text: 'Leave at the door',
                                                textSize: 14,
                                                textHeight: 18,
                                                textWeight: FontWeight.w500,
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(4.0),
                                            child: Checkbox(
                                              activeColor:
                                                  AppColors.primaryGreen,
                                              value: cartController
                                                  .isLeaveAtDoor.value,
                                              onChanged: (value) =>
                                                  cartController
                                                      .toggleLeaveAtDoor(),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Row(
                                            children: [
                                              Icon(Icons
                                                  .do_not_disturb_alt_outlined),
                                              SizedBox(width: 20),
                                              HeadText(
                                                text: 'Don\'t  ring the bell',
                                                textHeight: 14,
                                                textSize: 14,
                                                textWeight: FontWeight.w500,
                                              ),
                                            ],
                                          ),

                                          // Static Checkbox (no functionality)
                                          Container(
                                            padding: EdgeInsets.all(4.0),
                                            child: Checkbox(
                                              activeColor:
                                                  AppColors.primaryGreen,
                                              value: cartController
                                                  .isDontRingBell.value,
                                              onChanged: (value) =>
                                                  cartController
                                                      .toggleDontRingBell(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                CustomTextField(
                                  controller: cartController
                                      .customInstructionController,
                                  hintText:
                                      'Add notes for the Delivery partner',
                                  onChanged: (value) {
                                    cartController.setCustomInstruction(
                                        value); // Trigger validation and update
                                  },
                                  errorText: cartController
                                          .isCustomInstructionValid.value
                                      ? null
                                      : (cartController
                                              .customInstructionController
                                              .text
                                              .isEmpty
                                          ? null // No error if the field is empty
                                          : (cartController
                                                      .customInstructionController
                                                      .text
                                                      .length >
                                                  200
                                              ? 'Max 200 characters, letters and numbers only'
                                              : (RegExp(r'(http|https):\/\/')
                                                      .hasMatch(cartController
                                                          .customInstructionController
                                                          .text)
                                                  ? 'No links or URLs allowed'
                                                  : 'Special characters are not allowed'))),
                                ),

                                // TextField(
                                //   onChanged: (value) => cartController
                                //       .setCustomInstruction(value),
                                //   decoration: InputDecoration(
                                //     hintText:
                                //         'Add notes for the Delivery partner',
                                //     border: OutlineInputBorder(
                                //       borderRadius: BorderRadius.circular(12.0),
                                //       borderSide: BorderSide.none,
                                //     ),
                                //     filled: true,
                                //     fillColor: Colors.grey[200],
                                //   ),
                                //   maxLines: null,
                                //   minLines: 1,
                                //   textInputAction: TextInputAction.done,
                                // )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // HeadText(text: '${cartController.selectedInstructions}'),
                    Obx(() => Container(
                        // height: MediaQuery.of(context).size.height*1.5,

                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10)),
                          color: AppColors.background,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryBlack.withOpacity(0.2),
                              blurRadius: 20,
                            )
                          ],
                        ),
                        child: Column(children: [
                          orderController.orders.isEmpty &&
                                  addressController.userAddresses.length == 0 &&
                                  cartController.selectedAddress.isEmpty
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    HeadText(
                                      text: "Add address",
                                      textSize: 18,
                                      textColor: AppColors.primaryBlack,
                                      textWeight: FontWeight.w500,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.addAddress);
                                        },
                                        icon: Icon(Icons.add))
                                  ],
                                )
                              : addressController.userAddresses.length > 0 &&
                                      cartController.selectedAddress.value == ""
                                  ? Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0, horizontal: 18),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          HeadText(
                                            text: "Pick Address",
                                            textSize: 18,
                                            textColor: AppColors.primaryBlack,
                                            textWeight: FontWeight.w500,
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              Get.toNamed(Routes.userAddress);
                                            },
                                            icon: const Icon(
                                              Icons.add,
                                              color: Colors
                                                  .white, // Icon color to white
                                            ),
                                            style: IconButton.styleFrom(
                                              backgroundColor: AppColors
                                                  .primaryGreen, // Set container color to green
                                              shape:
                                                  const CircleBorder(), // Make it circular
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 7.0, horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.7,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: HeadText(
                                                textSize: 16,
                                                textColor:
                                                    AppColors.primaryBlack,
                                                textWeight: FontWeight.w500,
                                                isTextOverflow: false,
                                                maxLines: 3,
                                                text: cartController
                                                    .selectedAddress
                                                    .value, // Display selected address
                                              ),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              // cartController
                                              //     .clearSelectedAddress();
                                              Get.toNamed(Routes.userAddress);
                                            },
                                            child: Container(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 3,
                                                        horizontal: 3.0),
                                                child: Center(
                                                  child: HeadText(
                                                    text: "Change",
                                                    textSize: 13,
                                                    textColor:
                                                        AppColors.primaryGreen,
                                                  ),
                                                ),
                                              ),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: AppColors
                                                          .primaryGreen),
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.9,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryGreen,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Obx(() {
                                    return InkWell(
                                      onTap: cartController.isLoading.value
                                          ? null
                                          : () async {
                                              if (!kIsWeb) {
                                                if (cartController
                                                    .selectedAddress
                                                    .value
                                                    .isNotEmpty) {
                                                  cartController
                                                          .isLoading.value =
                                                      true; // Set loading to true

                                                  try {
                                                    bool isValid =
                                                        await cartController
                                                            .validatezipCode(
                                                                cartController
                                                                    .selectedAddresszipCode
                                                                    .value);

                                                    if (isValid) {
                                                      await orderController
                                                          .checkStockAndShowBottomSheet(
                                                              cartController
                                                                  .addressId
                                                                  .value);
                                                      // Clear instructions after placing the order
                                                      // cartController.clearInstructions();
                                                    } else {
                                                      showServiceUnavailableBottomSheet(
                                                          context);
                                                      // Show a message for invalid ZIP code
                                                      // CustomToast.showError("Invalid ZIP Code");
                                                      // cartController.clearInstructions(); // Clear instructions if invalid
                                                    }
                                                  } catch (e) {
                                                    // Handle potential errors
                                                    print("Error: $e");
                                                  } finally {
                                                    cartController
                                                            .isLoading.value =
                                                        false; // Reset loading state
                                                  }
                                                } else {
                                                  CustomToast.showError(
                                                      "Place order by installing the App");
                                                }
                                              }
                                            },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 18.0),
                                              child: cartController
                                                      .isLoading.value
                                                  ? const CupertinoActivityIndicator(
                                                      color: Colors.white,
                                                    ) // Show loading indicator when isLoading is true
                                                  : HeadText(
                                                      text: 'Proceed To Pay',
                                                      textColor:
                                                          AppColors.background,
                                                      textWeight:
                                                          FontWeight.w400,
                                                      textSize: 18.0,
                                                    ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: AppColors.secondaryGreen,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              '\$${exploreCartController.totalAmount.toStringAsFixed(2)}',
                                              style: TextStyle(
                                                color: AppColors.background,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ),
                                // child: Padding(
                                //     padding: const EdgeInsets.all(8.0),
                                //     child: Obx(() {
                                //       return InkWell(
                                //         onTap: cartController.isLoading.value
                                //             ? null
                                //             : () async {
                                //                 // print(cartController.selectedAddress);
                                //                 if (!kIsWeb) {
                                //                   if (cartController
                                //                       .selectedAddress
                                //                       .value
                                //                       .isNotEmpty) {
                                //                     bool isValid =
                                //                         await cartController
                                //                             .validatezipCode(
                                //                                 cartController
                                //                                     .selectedAddresszipCode
                                //                                     .value);
                                //
                                //                     if (isValid) {
                                //                       await orderController
                                //                           .checkStockAndShowBottomSheet(
                                //                               cartController
                                //                                   .addressId
                                //                                   .value);
                                //
                                //                       // Clear instructions after placing the order
                                //                       // cartController
                                //                       //     .clearInstructions();
                                //                     } else {
                                //                       showServiceUnavailableBottomSheet(
                                //                           context);
                                //                       // Show a message for invalid ZIP code
                                //                       // CustomToast.showError(
                                //                       //     "Invalid ZIP Code");
                                //                       // cartController
                                //                       //     .clearInstructions(); // Clear instructions if invalid
                                //                     }
                                //                   } else {
                                //                     CustomToast.showError(
                                //                         "Place order by installing the App");
                                //                   }
                                //                 }
                                //               },
                                //         child: Row(
                                //           mainAxisAlignment:
                                //               MainAxisAlignment.spaceBetween,
                                //           children: [
                                //             Expanded(
                                //               child: Padding(
                                //                 padding: const EdgeInsets.only(
                                //                     left: 18.0),
                                //                 child: cartController
                                //                         .isLoading.value
                                //                     ? const CupertinoActivityIndicator(
                                //                         color: Colors.white,
                                //                       ) // Show loading indicator when isLoading is true
                                //                     : HeadText(
                                //                         text: 'Proceed To Pay',
                                //                         textColor: AppColors
                                //                             .background,
                                //                         textWeight:
                                //                             FontWeight.w400,
                                //                         textSize: 18.0,
                                //                       ),
                                //               ),
                                //             ),
                                //             const SizedBox(width: 10),
                                //             Container(
                                //               padding:
                                //                   const EdgeInsets.symmetric(
                                //                       horizontal: 12,
                                //                       vertical: 8),
                                //               decoration: BoxDecoration(
                                //                 color: AppColors.secondaryGreen,
                                //                 borderRadius:
                                //                     BorderRadius.circular(12),
                                //               ),
                                //               child: Text(
                                //                 '\$${exploreCartController.totalAmount.toStringAsFixed(2)}',
                                //                 style: TextStyle(
                                //                   color: AppColors.background,
                                //                   fontWeight: FontWeight.w600,
                                //                   fontSize: 12.0,
                                //                 ),
                                //               ),
                                //             ),
                                //           ],
                                //         ),
                                //       );
                                //     })),

                                // floatingActionButton: FloatingActionButton.extended(
                                //   isExtended: true,
                                //   backgroundColor: AppColors.primaryGreen,
                                //   onPressed: () {
                                //      cartController.orderConfirm(Globals.userId!, "Hyderabad",
                                //                   OrderStatus.OrderConfirmed);
                                //   //  orderController.initPayment(context, email: "bhavani9230@gmail.com", amount: 50.0);

                                //   },
                                //   label: Row(
                                //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                                //     children: [
                                //       HeadText(
                                //         text: 'Proceed To Pay',
                                //         textColor: AppColors.background,
                                //         textWeight: FontWeight.w400,
                                //         textSize: 18.0,
                                //       ),
                                //       const SizedBox(width: 20,),
                                //       Container(
                                //         padding:
                                //             const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                //         decoration: BoxDecoration(
                                //           color: AppColors.secondaryGreen,
                                //           borderRadius: BorderRadius.circular(12),
                                //         ),
                                //         child: HeadText(
                                //           text: '\$${cartController.totalAmount.toStringAsFixed(2)}',
                                //           textColor: AppColors.background,
                                //           textWeight: FontWeight.w600,
                                //           textSize: 12.0,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ))
                        ])))
                  ])));
  }

  Widget buildHorizontalListForFruits() {
    return Obx(() {
      return exploreCartController.productItemsFruits.isEmpty
          ? Center(
              child: HeadText(
                text: 'No Suggestions',
                textSize: 18,
                textColor: AppColors.primaryBlack,
                textWeight: FontWeight.w500,
              ),
            )
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: exploreCartController.productItemsFruits.length,
              itemBuilder: (context, index) {
                final product = exploreCartController.productItemsFruits[index];
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 80, // Width of each item card
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 18),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.06,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                product.coverImg,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          ParaText(text: product.productName),
                          ParaText(text: product.categoryName),
                          ParaText(
                            text:
                                "\$ ${product.productPrice.toStringAsFixed(2)}",
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 5,
                      child: Obx(() {
                        final isLoading = exploreCartController
                            .loadingProductIds
                            .contains(product.productId);
                        return InkWell(
                          onTap: () async {
                            if (isLoading)
                              return; // Prevent duplicate taps while loading
                            exploreCartController.setLoading(
                                product.productId, true);
                            try {
                              await exploreCartController
                                  .addItemToCart(CartModel(
                                cartId: "",
                                userId: Globals.userId!,
                                createdAt: Timestamp.now(),
                                updatedAt: Timestamp.now(),
                                productId: product.productId,
                                quantity: 1.obs,
                                price: product.productPrice,
                                productImg: product.coverImg,
                                productQuantity: product.productQuantity,
                                productname: product.productName,
                              ));
                              exploreCartController.productItemsFruits
                                  .removeWhere((item) =>
                                      item.productId == product.productId);
                            } finally {
                              exploreCartController.setLoading(
                                  product.productId, false);
                            }
                          },
                          child: isLoading
                              ? const CupertinoActivityIndicator()
                              : Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: AppColors.primaryGreen,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                        );
                      }),
                    ),
                  ],
                );
              },
            );

      // : ListView.builder(
      //     scrollDirection: Axis.horizontal,
      //     itemCount: exploreCartController.productItemsFruits
      //         .length, // Adjust based on the number of items
      //     itemBuilder: (context, index) {
      //       final product = exploreCartController.productItemsFruits[index];
      //       return Stack(
      //         clipBehavior: Clip.none,
      //         children: [
      //           Container(
      //             width: 80, // Width of each item card
      //             margin: const EdgeInsets.symmetric(horizontal: 8.0),
      //             decoration: BoxDecoration(
      //               borderRadius: BorderRadius.circular(8.0),
      //             ),
      //             child: Column(
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               mainAxisAlignment: MainAxisAlignment.start,
      //               children: [
      //                 SizedBox(
      //                   height: 18,
      //                 ),
      //                 SizedBox(
      //                     height: MediaQuery.of(context).size.height * 0.06,
      //                     child: ClipRRect(
      //                         borderRadius: BorderRadius.circular(12),
      //                         child: Image.network(
      //                           product.coverImg,
      //                           fit: BoxFit.cover,
      //                         ))),
      //                 ParaText(text: product.productName),
      //                 // const ParaText(
      //                 //   text: "Currently Unavailable",
      //                 //   maxLines: 2,
      //                 //   isTextOverflow: false,
      //                 // ),
      //                 ParaText(text: "${product.categoryName}"),
      //                 ParaText(
      //                     text:
      //                         "\$ ${product.productPrice.toStringAsFixed(2)}")
      //               ],
      //             ),
      //           ),
      //           Positioned(
      //               top: 8,
      //               right: 5,
      //               child: InkWell(
      //                 onTap: () async {
      //                   await exploreCartController.addItemToCart(CartModel(
      //                       cartId: "",
      //                       userId: Globals.userId!,
      //                       createdAt: Timestamp.now(),
      //                       updatedAt: Timestamp.now(),
      //                       productId: product.productId,
      //                       quantity: 1,
      //                       price: product.productPrice,
      //                       productImg: product.coverImg,
      //                       productQuantity: product.productQuantity,
      //                       productname: product.productName));
      //                   exploreCartController.productItemsFruits
      //                       .removeWhere((item) =>
      //                           item.productId == product.productId);
      //                   // setState(() {});
      //                 },
      //                 child: exploreCartController.isLoading.value
      //                     ? const CupertinoActivityIndicator()
      //                     : Container(
      //                         height: 20,
      //                         width: 20,
      //                         decoration: BoxDecoration(
      //                             borderRadius: BorderRadius.circular(20),
      //                             color: AppColors.primaryGreen),
      //                         child: Icon(
      //                           Icons.add,
      //                           size: 18,
      //                           color: Colors.white,
      //                         )),
      //               )),
      //         ],
      //       );
      //     },
      //   );
    });
    //
  }

  Widget buildHorizontalListForVeggies() {
    return Obx(() {
      return exploreCartController.productItemsVeggies.isEmpty
          ? Center(
              child: HeadText(
                text: 'No Suggestions',
                textSize: 18,
                textColor: AppColors.primaryBlack,
                textWeight: FontWeight.w500,
              ),
            )
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: exploreCartController.productItemsVeggies.length,
              itemBuilder: (context, index) {
                final product =
                    exploreCartController.productItemsVeggies[index];
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 80, // Width of each item card
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 18),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.06,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                product.coverImg,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          ParaText(text: product.productName),
                          ParaText(text: product.categoryName),
                          ParaText(
                            text:
                                "\$ ${product.productPrice.toStringAsFixed(2)}",
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 5,
                      child: Obx(() {
                        final isLoading = exploreCartController
                            .loadingProductIds
                            .contains(product.productId);
                        return InkWell(
                          onTap: () async {
                            if (isLoading)
                              return; // Prevent duplicate taps while loading
                            exploreCartController.setLoading(
                                product.productId, true);
                            try {
                              await exploreCartController
                                  .addItemToCart(CartModel(
                                cartId: "",
                                userId: Globals.userId!,
                                createdAt: Timestamp.now(),
                                updatedAt: Timestamp.now(),
                                productId: product.productId,
                                quantity: 1.obs,
                                price: product.productPrice,
                                productImg: product.coverImg,
                                productQuantity: product.productQuantity,
                                productname: product.productName,
                              ));
                              exploreCartController.productItemsVeggies
                                  .removeWhere((item) =>
                                      item.productId == product.productId);
                            } finally {
                              exploreCartController.setLoading(
                                  product.productId, false);
                            }
                          },
                          child: isLoading
                              ? const CupertinoActivityIndicator()
                              : Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: AppColors.primaryGreen,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                        );
                      }),
                    ),
                  ],
                );
              },
            );
    });
    //
  }

  Widget container(BuildContext context, Widget child) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color:
                AppColors.primaryBlack.withOpacity(0.2), // Light shadow color

            blurRadius: 20, // Soft blur for a smooth look
            offset: const Offset(
                6, 20), // Slight vertical offset for a lifting effect
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: child,
      ),
    );
  }

  Widget amountRow(BuildContext context, String type, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        HeadText(
          text: type,
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 11.8,
        ),
        HeadText(
          text: amount,
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 11.8,
        ),
      ],
    );
  }
}
//       body: Padding(
//         padding: const EdgeInsets.all(16.0), // Changed for better layout
//         child: Obx(
//           () => Column(
//             children: [
//               // Cart items section
//               Container(
//                 height: 400, // Changed for better layout
//                 child: ListView.builder(
//                   itemCount: cartController
//                       .cartItems.length, // Assuming 4 identical items
//                   itemBuilder: (context, index) {
//                     final item = cartController.cartItems[index];
//                     final productId = item.productId;
//                     // if (!cartController.productDetails.containsKey(productId)) {
//                     //     cartController.fetchSingleProductByCategory(productId);
//                     //   }
//                     //    final product = cartController.productDetails[productId];
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Color.fromRGBO(
//                               245, 245, 245, 1), // Background color
//                           borderRadius: BorderRadius.circular(
//                               12), // Border radius for rounded corners
//                         ),
//                         child: CustomCheckboxListTile(
//                           isChecked: item.isSelected.value,
//                           onChanged: (bool? value) {
//                             cartController.toggleItemSelection(index);
//                           },
//                           leading: Container(
//                             width: 200,
//                             child: Image.network(
//                               item.productImg,
//                               // product!.coverImg, // Image asset
//                               width: 50,
//                               height: 50,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           title: HeadText(
//                             text: item.productname,
//                             textColor: AppColors.primaryBlack,
//                             textWeight: FontWeight.w800,
//                             textSize: 12,
//                             isTextOverflow: false,
//                             maxLines: 2,
//                           ),
//                           subtitle: HeadText(
//                               text:
//                                   '${item.productQuantity} KG, ${item.price}'),
//                           trailing: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       cartController.decrementQuantity(
//                                           item.cartId, item.quantity.value);
//                                     },
//                                     child: Container(
//                                       width: 28,
//                                       height: 28,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(6),
//                                         color: AppColors.secondaryBlack,
//                                       ),
//                                       child: const Icon(
//                                         size: 16,
//                                         Icons.remove,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),

//                                   Container(
//                                     width: 24,
//                                     child: ParaText(
//                                       textAlign: TextAlign.center,
//                                       text: '${item.quantity}',
//                                       textSize: 11.62,
//                                       textWeight: FontWeight.w600,
//                                       textColor: AppColors.primaryBlack,
//                                     ),
//                                   ), //DISPLAY QUANTITY
//                                   SizedBox(
//                                     width: 20.0,
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       cartController.incrementQuantity(
//                                           item.cartId, item.quantity.value);
//                                     },
//                                     child: Container(
//                                       width: 28,
//                                       height: 28,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(6),
//                                         color: AppColors.primaryGreen,
//                                       ),
//                                       child: const Icon(
//                                         size: 16,
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 20.0,
//                                   ),
//                                   Container(
//                                     child: HeadText(
//                                       text:
//                                           '\$  ${item.price * item.quantity.value}',
//                                       textColor: AppColors.primaryBlack,
//                                       textWeight: FontWeight.w600,
//                                       textSize: 16.8,
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 20.0,
//                                   ),
//                                   IconButton(
//                                       onPressed: () {
//                                         cartController
//                                             .removeItemFromCart(item.cartId);
//                                       },
//                                       icon: Icon(
//                                         Icons.delete_outline_outlined,
//                                         color: AppColors.secondaryBlack,
//                                       )),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               SizedBox(
//                 height: 20,
//               ),
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       Column(
//                         children: [
//                           SizedBox(
//                             width: 20,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 HeadText(
//                                   text: 'Missed something?',
//                                   textColor: AppColors.primaryBlack,
//                                   textWeight: FontWeight.w600,
//                                   textSize: 14,
//                                 ),
//                                 SizedBox(
//                                   width: 150,
//                                 ),
//                                 Container(
//                                   height: 20,
//                                   width: 20,
//                                   decoration: BoxDecoration(
//                                       color: AppColors.primaryGreen,
//                                       borderRadius: BorderRadius.circular(6)),
//                                   child: InkWell(
//                                     onTap: () {
//                                       // inc();
//                                     },
//                                     child: Icon(
//                                       size: 14,
//                                       Icons.add,
//                                       color: AppColors.background,
//                                     ),
//                                   ),
//                                 ),
//                                 HeadText(
//                                   text: 'Add More items',
//                                   textColor: AppColors.primaryGreen,
//                                   textWeight: FontWeight.w600,
//                                   textSize: 14,
//                                 )
//                               ],
//                             ),
//                           ),

//                           //apply coupon section
//                           Padding(
//                             padding: const EdgeInsets.all(20.0),
//                             child: Container(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Image.asset(
//                                         'assets/images/coupon.jpeg',
//                                         height: 20,
//                                         width: 16,
//                                       ),
//                                       const SizedBox(
//                                         width: 20,
//                                       ),
//                                       HeadText(
//                                         text: 'Apply Coupon',
//                                         textColor: AppColors.primaryBlack,
//                                         textWeight: FontWeight.w700,
//                                         textSize: 14,
//                                       ),
//                                     ],
//                                   ),
//                                   Container(
//                                       height: 20.16,
//                                       width: 20.16,
//                                       decoration: BoxDecoration(
//                                           color: AppColors.secondaryBlack,
//                                           borderRadius:
//                                               BorderRadius.circular(36)),
//                                       child: InkWell(
//                                         onTap: () {
//                                           //apply coupon logic here
//                                         },
//                                         child: Icon(
//                                           size: 20,
//                                           Icons.add,
//                                           color: AppColors.background,
//                                         ),
//                                       )),
//                                 ],
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: 5,
//                       ),

//                       // Coupon section
//                       Padding(
//                         padding: EdgeInsets.all(
//                             16.0), // You can set a default padding for other cases, like tablet

//                         child: Container(
//                           height: 37.0,
//                           decoration: BoxDecoration(
//                             color: Color.fromRGBO(127, 198, 160, 2),

//                             borderRadius: BorderRadius.circular(
//                                 20), // Corrected this part
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Container(
//                               width: Responsive.isDesktop(context) ||
//                                       Responsive.isDesktopLarge(context)
//                                   ? 1500
//                                   : Responsive.isTablet(context) ||
//                                           Responsive.isMobileLarge(context)
//                                       ? 500
//                                       : 400,
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'Coupon Applied!',
//                                     textColor: AppColors.background,
//                                     textSize: 14,
//                                     textWeight: FontWeight.w500,
//                                   ),
//                                   HeadText(
//                                     text: 'ORGANOFRESH',
//                                     textColor: AppColors.background,
//                                     textSize: 11.67,
//                                     textWeight: FontWeight.w500,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           width: 500,
//                           child: GestureDetector(
//                             onTap: () {
//                               TipBottomSheet(context);
//                             },
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Column(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceAround,
//                                   children: [
//                                     HeadText(
//                                       text: 'Delivery  driver tip ',
//                                       textColor: AppColors.primaryBlack,
//                                       textSize: 17,
//                                       textWeight: FontWeight.w600,
//                                     ),
//                                     SizedBox(
//                                       height: 5,
//                                     ),
//                                     ParaText(
//                                       text: 'This goes to the delivery driver',
//                                       textColor: AppColors.secondaryBlack,
//                                       textSize: 12,
//                                       textWeight: FontWeight.w500,
//                                     ),
//                                     SizedBox(width: 8),
//                                   ],
//                                 ),
//                                 IconButton(
//                                     onPressed: () {
//                                       TipBottomSheet(context);
//                                     },
//                                     icon: Icon(Icons.chevron_right)),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.all(
//                           Responsive.isDesktop(context) ||
//                                   Responsive.isDesktopLarge(context)
//                               ? 40
//                               : Responsive.isMobile(context)
//                                   ? 40
//                                   : 32,
//                         ),
//                         child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               HeadText(
//                                 text: 'Your Bill',
//                                 textColor: AppColors.primaryBlack,
//                                 textWeight: FontWeight.w700,
//                                 textSize: 16.8,
//                               ),
//                               Divider(
//                                 color: AppColors.primaryBlack,
//                               ),
//                               // Cart row
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'Cart',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                   HeadText(
//                                     text: '\$ ${0}',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               // Taxes row
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'taxes',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                   HeadText(
//                                     text: '\$ ${0}',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               // Delivery & Handling row
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'Delivery & Handling',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                   HeadText(
//                                     text: '\$${0}',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 11.8,
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 20),

//                               // Total row
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'TOTAL',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 14.8,
//                                   ),
//                                   HeadText(
//                                     text:
//                                         '\$${cartController.totalPrice.toStringAsFixed(2)}',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w700,
//                                     textSize: 14.8,
//                                   ),
//                                 ],
//                               ),
//                             ]),
//                       ),

//                       Column(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   HeadText(
//                                     text: 'Ordering for someone else?',
//                                     textColor: AppColors.primaryBlack,
//                                     textWeight: FontWeight.w600,
//                                     textSize: 17,
//                                   ),
//                                   SizedBox(
//                                     width: 80,
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(20.0),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                           border: Border.all(
//                                             color: AppColors.primaryGreen,
//                                           )),
//                                       child: HeadText(
//                                         text: 'Add Details',
//                                         textColor: AppColors.primaryGreen,
//                                         textWeight: FontWeight.w600,
//                                         textSize: 12,
//                                       ),
//                                     ),
//                                   )
//                                 ]),
//                           )
//                         ],
//                       ),
//                       Container(
//                         child: Column(
//                           children: [
//                             Row(
//                               children: [
//                                 Icon(Icons.call_outlined),
//                                 SizedBox(width: 20),
//                                 HeadText(
//                                   text: 'Call when you arrive',
//                                   textHeight: 14,
//                                   textWeight: FontWeight.w500,
//                                 ),
//                                 SizedBox(width: 280),
//                                 // Static Checkbox (no functionality)
//                                 Container(
//                                   padding: EdgeInsets.all(4.0),
//                                   child: Checkbox(
//                                     value:
//                                         false, // This will always be unchecked
//                                     onChanged: null, // No functionality
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.door_front_door_outlined),
//                                 SizedBox(width: 20),
//                                 HeadText(
//                                   text: 'Leave at the door',
//                                   textHeight: 18,
//                                   textWeight: FontWeight.w500,
//                                 ),
//                                 SizedBox(width: 295),
//                                 // Static Checkbox (no functionality)
//                                 Container(
//                                   padding: EdgeInsets.all(4.0),
//                                   child: Checkbox(
//                                     value:
//                                         false, // This will always be unchecked
//                                     onChanged: null, // No functionality
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.do_not_disturb_alt_outlined),
//                                 SizedBox(width: 20),
//                                 HeadText(
//                                   text: 'Don\'t  ring the bell',
//                                   textHeight: 14,
//                                   textWeight: FontWeight.w500,
//                                 ),
//                                 SizedBox(width: 295),
//                                 // Static Checkbox (no functionality)
//                                 Container(
//                                   padding: EdgeInsets.all(4.0),
//                                   child: Checkbox(
//                                     value:
//                                         false, // This will always be unchecked
//                                     onChanged: null, // No functionality
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(
//                         height: 20,
//                       ),
//                       TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Add notes for the driver',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12.0),
//                             borderSide:
//                                 BorderSide.none, // Removes the outline border
//                           ),
//                           filled:
//                               true, // Ensures the background color is applied
//                           fillColor: Colors.grey[200],
//                         ),
//                       ),
//                       SizedBox(
//                         height: 5,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             ParaText(text: 'Max 50 Charcters'),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           color: Color.fromRGBO(245, 245, 245, 1),
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize
//                                 .min, // Take the minimum space needed
//                             children: [
//                               ListTile(
//                                 leading: Image.asset(
//                                   'assets/images/delivery.jpeg',
//                                   width: 24,
//                                   height: 24,
//                                 ),
//                                 title: HeadText(
//                                   text: 'Delivery',
//                                   textColor: AppColors.primaryBlack,
//                                   textSize: 17,
//                                   textWeight: FontWeight.w600,
//                                 ),
//                                 trailing: Row(
//                                   mainAxisSize: MainAxisSize
//                                       .min, // Use min to wrap the contents tightly
//                                   children: [
//                                     ParaText(
//                                       text: 'Select Method',
//                                       textColor: AppColors.secondaryBlack,
//                                       textSize: 15,
//                                       textWeight: FontWeight.w500,
//                                     ),
//                                     SizedBox(
//                                         width:
//                                             8), // Space between text and icon
//                                     Icon(
//                                       Icons.chevron_right,
//                                       color: AppColors.secondaryBlack,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 20),
//                               ListTile(
//                                 leading: Icon(
//                                   Icons.payment_outlined,
//                                   color: AppColors.primaryGreen,
//                                 ),
//                                 title: HeadText(
//                                   text: 'Payment',
//                                   textColor: AppColors.primaryBlack,
//                                   textSize: 17,
//                                   textWeight: FontWeight.w600,
//                                 ),
//                                 trailing: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Text(
//                                       '*****4321',
//                                       style: TextStyle(
//                                         color: AppColors.primaryGreen,
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     Expanded(
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.end,
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           ParaText(
//                                             text: 'Change',
//                                             textColor: AppColors.secondaryBlack,
//                                             textSize: 15,
//                                             textWeight: FontWeight.w500,
//                                           ),
//                                           SizedBox(width: 8),
//                                           Icon(
//                                             Icons.chevron_right,
//                                             color: AppColors.secondaryBlack,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 20),
//                               ListTile(
//                                 leading: Icon(Icons.attach_money_rounded),
//                                 title: HeadText(
//                                   text: 'Total cost',
//                                   textColor: AppColors.primaryBlack,
//                                   textSize: 17,
//                                   textWeight: FontWeight.w600,
//                                 ),
//                                 trailing: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     HeadText(
//                                       text:
//                                           '\$${cartController.totalPrice.toStringAsFixed(2)}',
//                                       textColor: AppColors.primaryGreen,
//                                       textSize: 17,
//                                       textWeight: FontWeight.w600,
//                                     ),
//                                     Expanded(
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.end,
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           ParaText(
//                                             text: 'View Order Details',
//                                             textColor: AppColors.secondaryBlack,
//                                             textSize: 15,
//                                             textWeight: FontWeight.w500,
//                                           ),
//                                           SizedBox(width: 8),
//                                           Icon(
//                                             Icons.chevron_right,
//                                             color: AppColors.secondaryBlack,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     ),
//   ),
// ),
//     );
//   }
// }
