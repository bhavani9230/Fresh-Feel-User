import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:googleapis/admob/v1.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/presentation/widgets/delete_orders_alert_box.dart';
import 'package:vavfoods/routes/routes.dart';
import '../../../constants/app_colors.dart';
import '../../../controllers/orders_controller.dart';
import '../../../data/models/order_model.dart';
import '../../controllers/cart_controller_for_cart_screen.dart';
import '../../globals/globals.dart';
import '../widgets/mytext.dart';
import '../widgets/paraText.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({super.key});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  final OrdersController ordersController = Get.find<OrdersController>();
  late final OrderModel order = Get.arguments as OrderModel;
  final cartController = Get.find<CartControllerForCartScreen>();

  // int activeStep = 1;

  @override
  void initState() {
    super.initState();

    ordersController.updateTrackerData(order);
    ordersController.listenToOrderUpdates(order.orderId);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // This will rebuild whenever trackerData changes
      final trackerData =
          ordersController.trackerData.value; // Access the value properly
      print(order.orderStatus.toString().split('.'));

      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: AppColors.background,
            elevation: 1,
            leading: IconButton(
              icon: Icon(
                size: 26,
                Icons.chevron_left,
                color: AppColors.primaryBlack,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeadText(
                      text: '#${order.orderId}',
                      textSize: 13,
                      textWeight: FontWeight.w600,
                      textColor: AppColors.primaryBlack,
                    ),
                    ParaText(
                      text: order.items.length == 1
                          ? '${order.items.length} Item'
                          : '${order.items.length} Items',
                      // text: '${order.items.length} items',
                      textSize: 14,
                      textColor: AppColors.secondaryBlack,
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    //    Globals.formatTimestamp(order.updatedAt)

                    print(
                        "Order updatedAt: ${Globals.formatTimestamp(order.updatedAt)}");

                    Get.toNamed(Routes.orderSupport, arguments: order.orderId);
                  },
                  icon: const Icon(
                    Icons.support_agent,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (order.orderStatus.toString().split('.').last ==
                      "cancelled")
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 8, // Outer Circle
                                  backgroundColor: Colors.white,
                                  child: CircleAvatar(
                                    radius: 7, // Inner Circle
                                    backgroundColor: Colors.green,
                                    child: Icon(
                                      Icons.check, // Checkmark icon
                                      color:
                                          Colors.white, // White checkmark color
                                      size: 10, // Adjust the size as needed
                                    ),
                                  ),
                                ),
                                // const SizedBox(width: 10),
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order Placed',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.green,
                                  ),
                                ),
                                ParaText(
                                  text:
                                      Globals.formatTimestamp(order.createdAt),
                                  textColor: AppColors.primaryBlack,
                                  textSize: 10,
                                )
                              ],
                            ),
                          ],
                        ),
                        // Line after first step
                        Container(
                          height: 40,
                          width: 2,
                          color: order.orderStatus.toString().split('.').last ==
                                  "cancelled"
                              ? Colors.green
                              : Colors.grey,
                          margin: const EdgeInsets.only(left: 7),
                        ),
                        Row(children: [
                          CircleAvatar(
                            radius: 8, // Outer Circle
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 7, // Inner Circle
                              backgroundColor: Colors.red,
                              child: Icon(
                                Icons.check, // Checkmark icon
                                color: Colors.white, // White checkmark color
                                size: 10, // Adjust the size as needed
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                'Order Cancelled',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.red,
                                ),
                              ),
                              ParaText(
                                text: Globals.formatTimestamp(order.updatedAt),
                                textColor: AppColors.primaryBlack,
                                textSize: 10,
                              ),
                              // ParaText(
                              //   text: DateFormat('yyyy-MM-dd, HH:mm')
                              //       .format(DateTime.now()),
                              //   textColor: AppColors.primaryBlack,
                              //   textSize: 10,
                              // ),
                            ],
                          ),
                        ]),

// Line after first step
                      ],
                    )
                  else ...[
                    // First Step
                    Row(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 8, // Outer Circle
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 7, // Inner Circle
                                backgroundColor: Colors.green,
                                child: Icon(
                                  Icons.check, // Checkmark icon
                                  color: Colors.white, // White checkmark color
                                  size: 10, // Adjust the size as needed
                                ),
                              ),
                            ),
                            // const SizedBox(width: 10),
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Order Placed',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Colors.green,
                              ),
                            ),
                            ParaText(
                              text: Globals.formatTimestamp(order.createdAt),
                              textColor: AppColors.primaryBlack,
                              textSize: 10,
                            )
                          ],
                        ),
                      ],
                    ),
                    // Line after first step
                    Container(
                      height: 50,
                      width: 2,
                      color: order.orderStatus.toString().split('.').last ==
                                  "orderConfirmed" ||
                              order.orderStatus.toString().split('.').last ==
                                  "packed" ||
                              order.orderStatus.toString().split('.').last ==
                                  "outForDelivery" ||
                              order.orderStatus.toString().split('.').last ==
                                  "delivered"
                          ? Colors.green
                          : Colors.grey,
                      margin: const EdgeInsets.only(left: 7),
                    ),

                    // Second Step
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 8, // Outer circle
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 7, // Inner circle
                            backgroundColor:
                                order.orderStatus.toString().split('.').last ==
                                            "packed" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "outForDelivery" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                            child: order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "packed" ||
                                    order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "outForDelivery" ||
                                    order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "delivered"
                                ? Icon(
                                    Icons.check, // White checkmark
                                    color: Colors.white,
                                    size: 10, // Adjust size as needed
                                  )
                                : null, // No checkmark if not packed or beyond
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Order Packed',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color:
                                order.orderStatus.toString().split('.').last ==
                                            "packed" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "outForDelivery" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    // Line after second step
                    Container(
                      height: 40,
                      width: 2,
                      color: order.orderStatus.toString().split('.').last ==
                                  "outForDelivery" ||
                              order.orderStatus.toString().split('.').last ==
                                  "delivered"
                          ? Colors.green
                          : Colors.grey,
                      margin: const EdgeInsets.only(left: 7),
                    ),
                    // Third Step
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 8, // Outer circle
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 7, // Inner circle
                            backgroundColor:
                                order.orderStatus.toString().split('.').last ==
                                            "outForDelivery" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                            child: order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "outForDelivery" ||
                                    order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "delivered"
                                ? Icon(
                                    Icons.check, // White checkmark
                                    color: Colors.white,
                                    size: 10, // Adjust size to fit the circle
                                  )
                                : null, // No checkmark if conditions are not met
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Out for Delivery',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color:
                                order.orderStatus.toString().split('.').last ==
                                            "outForDelivery" ||
                                        order.orderStatus
                                                .toString()
                                                .split('.')
                                                .last ==
                                            "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    // Line after third step
                    Container(
                      height: 40,
                      width: 2,
                      color: order.orderStatus.toString().split('.').last ==
                              "delivered"
                          ? Colors.green
                          : Colors.grey,
                      margin: const EdgeInsets.only(left: 7),
                    ),
                    // Fourth Step
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 8, // Outer circle
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 7, // Inner circle
                            backgroundColor:
                                order.orderStatus.toString().split('.').last ==
                                        "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                            child: order.orderStatus
                                        .toString()
                                        .split('.')
                                        .last ==
                                    "delivered"
                                ? Icon(
                                    Icons.check, // White checkmark
                                    color: Colors.white,
                                    size: 10, // Adjust size to fit the circle
                                  )
                                : null, // No checkmark if conditions are not met
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delivered',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: order.orderStatus
                                            .toString()
                                            .split('.')
                                            .last ==
                                        "delivered"
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 4), // Space between texts
                            ParaText(
                              text:
                                  'Expected at ${Globals.formatTimestamp(Timestamp.fromMillisecondsSinceEpoch(
                                order.updatedAt
                                    .toDate()
                                    .add(
                                      Duration(
                                        hours: order.express
                                            ? 24
                                            : 48, // Add 24 or 48 hours
                                      ),
                                    )
                                    .millisecondsSinceEpoch,
                              ))}',
                              textColor: AppColors.primaryBlack,
                              textSize: 12,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ]
                ]),
                SizedBox(height: 24),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     // Row(
                //     //   children: [
                //     //     Icon(Icons.check_circle,
                //     //         color: AppColors.TertiaryGreen, size: 16),
                //     //     const SizedBox(width: 4),
                //     //     ParaText(
                //     //       text:
                //     //           'Order created at ${Globals.formatTimestamp(order.createdAt)}',
                //     //       textSize: 12,
                //     //       textColor: AppColors.secondaryBlack,
                //     //     ),
                //     //   ],
                //     // ),
                //     Container(
                //       padding: const EdgeInsets.symmetric(
                //           horizontal: 8, vertical: 4),
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(4),
                //       ),
                //       child: HeadText(
                //         text: 'ON TIME',
                //         textSize: 10,
                //         textWeight: FontWeight.bold,
                //         textColor: AppColors.background,
                //       ),
                //     ),
                //   ],
                // ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeadText(
                      text: 'DELIVERY METHOD',
                      textSize: 15,
                      textWeight: FontWeight.w600,
                      textColor: AppColors.secondaryBlack,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        order.express
                            ? Image.asset(
                                'assets/images/express.jpeg',
                                width: 24,
                                height: 24,
                              ) // For express delivery
                            : Icon(
                                Icons.local_shipping, // For standard delivery
                                color: const Color.fromARGB(255, 122, 117, 117),
                                size: 20,
                              ),
                        const SizedBox(width: 8),
                        HeadText(
                          text: order.express
                              ? "Express Delivery"
                              : "Standard Delivery",
                          textSize: 14,
                          textWeight: FontWeight.w500,
                          textColor: AppColors.primaryBlack,
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadText(
                          text: 'User Delivery Instruction',
                          textSize: 15,
                          textWeight: FontWeight.w600,
                          textColor: AppColors.secondaryBlack,
                        ),
                        SizedBox(height: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: order.deliveryInstructions.isNotEmpty
                              ? order.deliveryInstructions
                                  .split(
                                      ',') // Split the string into a list of instructions
                                  .map((instruction) => Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 6.0),
                                        child: Text(
                                          instruction
                                              .trim(), // Remove any leading or trailing whitespace
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.secondaryBlack,
                                          ),
                                        ),
                                      ))
                                  .toList()
                              // Convert the Iterable to a list of widgets
                              : [
                                  Text(
                                    'No instructions provided.',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.secondaryBlack,
                                    ),
                                  ),
                                ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 8,
                ),

                const SizedBox(width: 8),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        HeadText(
                          textAlign: TextAlign.justify,
                          text: 'BILL DETAILS',
                          textColor: AppColors.secondaryBlack,
                          textSize: 15,
                          textWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: order.items.length * 80,
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: order.items.length,
                        itemBuilder: (context, index) {
                          final Map<String, dynamic> orderItems =
                              order.items[index];
                          // final double price = orderItems['price'] ?? 0.00;
                          final String productId =
                              orderItems['productId'] ?? 'Unknown ID';
                          final int quantity = orderItems['quantity'] ?? 1;

                          return FutureBuilder<ProductModel?>(
                              future:
                                  ordersController.getProductById(productId),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 5),
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        height: 100,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                      ),
                                    ),
                                  );
                                } else if (snapshot.hasError ||
                                    snapshot.data == null) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 5),
                                    child: Card(
                                      elevation: 5,
                                      color: AppColors.lightGrey,
                                      child: ListTile(
                                        leading: const Icon(Icons.error,
                                            color: Colors.red),
                                        title: const HeadText(
                                          text: "Product not found",
                                          textSize: 16,
                                        ),
                                        subtitle: HeadText(
                                            text: "Product ID: $productId"),
                                      ),
                                    ),
                                  );
                                } else {
                                  final product = snapshot.data;
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: ListTile(
                                      title: HeadText(
                                        text:
                                            "${product!.productName} x $quantity",
                                        textSize: 14,
                                        textWeight: FontWeight.w600,
                                      ),
                                      subtitle: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // HeadText(
                                          //   text: product.categoryName,
                                          //   textSize: 12,
                                          //   textWeight: FontWeight.w400,
                                          // ),
                                          HeadText(
                                            isTextOverflow: false,
                                            text:
                                                '\$${product.productPrice.toStringAsFixed(2)}',
                                            textColor: AppColors.primaryBlack,
                                            textSize: 12,
                                            textWeight: FontWeight.w400,
                                          ),
                                          HeadText(
                                            text: "${product.productQuantity} ",
                                            textSize: 12,
                                            textWeight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                      trailing: HeadText(
                                        text:
                                            "\$${(product.productPrice * quantity).toStringAsFixed(2)}",
                                        textSize: 14,
                                        textWeight: FontWeight.w500,
                                      ),
                                    ),
                                  );
                                }
                              });
                        },
                      ),
                    ),

                    Divider(height: 1, color: AppColors.secondaryBlack),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeadText(
                                text: 'Cart Amount',
                                textColor: AppColors.secondaryBlack,
                                textSize: 14,
                                textWeight: FontWeight.w500,
                              ),
                              HeadText(
                                text:
                                    '\$${order.totalPrice['cartAmount'].toStringAsFixed(2)}',
                                textColor: AppColors.secondaryBlack,
                                textSize: 14,
                                textWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeadText(
                                text: 'Packing & Handling',
                                textColor: AppColors.secondaryBlack,
                                textSize: 14,
                                textWeight: FontWeight.w500,
                              ),
                              HeadText(
                                text:
                                    '\$${order.totalPrice['deliveryHandling'].toStringAsFixed(2)}',
                                textColor: AppColors.secondaryBlack,
                                textSize: 14,
                                textWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          order.express
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HeadText(
                                      text: 'ExpressDelivery Charges',
                                      textColor: AppColors.secondaryBlack,
                                      textSize: 14,
                                      textWeight: FontWeight.w500,
                                    ),
                                    HeadText(
                                      text:
                                          '\$${(order.totalPrice['expressDelivery']).toStringAsFixed(2)}',
                                      textColor: AppColors.secondaryBlack,
                                      textSize: 14,
                                      textWeight: FontWeight.w500,
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                          order.totalPrice['tipAmount'] != 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HeadText(
                                      text: 'Tip Amount',
                                      textColor: AppColors.secondaryBlack,
                                      textSize: 14,
                                      textWeight: FontWeight.w500,
                                    ),
                                    HeadText(
                                      text:
                                          '\$${(order.totalPrice['tipAmount']).toStringAsFixed(2)}',
                                      textColor: AppColors.secondaryBlack,
                                      textSize: 14,
                                      textWeight: FontWeight.w500,
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                          Divider(color: AppColors.secondaryBlack),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeadText(
                                text: 'Bill Total',
                                textColor: AppColors.secondaryBlack,
                                textSize: 14,
                                textWeight: FontWeight.w500,
                              ),
                              Row(
                                children: [
                                  HeadText(
                                    text: 'Paid Via Stripe',
                                    textColor: AppColors.primaryBlack,
                                    textSize: 14,
                                    textWeight: FontWeight.w700,
                                  ),
                                  const SizedBox(width: 10),
                                  HeadText(
                                    text:
                                        '\$${order.totalPrice['totalAmount'].toStringAsFixed(2)}',
                                    textColor: AppColors.primaryBlack,
                                    textSize: 14,
                                    textWeight: FontWeight.w700,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              order.orderStatus.toString().split(".").last ==
                                          "orderConfirmed" ||
                                      order.orderStatus
                                              .toString()
                                              .split(".")
                                              .last ==
                                          "packed"
                                  ? InkWell(
                                      onTap: () {
                                        showConfirmOrderDeleteDialog(context,
                                            () {
                                          ordersController
                                              .cancelOrders(order.orderId);
                                        });
                                      },
                                      child: Container(
                                        width: 100,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: Colors.red),
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                        child: const Center(
                                            child: HeadText(
                                          text: "Cancel",
                                          textSize: 16,
                                          textColor: Colors.red,
                                        )),
                                      ),
                                    )
                                  : const SizedBox(),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Divider(color: AppColors.secondaryBlack),
                  ],
                ),
                const SizedBox(height: 20),
              ])));
    });
  }
}
