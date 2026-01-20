import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/orders_controller.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/routes/routes.dart';

import '../../../globals/globals.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  _OrdersState createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  final OrdersController ordersController = Get.find<OrdersController>();

  @override
  void initState() {
    super.initState();
    ordersController.fetchUserOrdersHistory();
  }

  @override
  Widget build(BuildContext context) {
    ordersController.fetchUserOrders();
    final sortedOrdersList = ordersController.orders
      ..sort((a, b) => b.createdAt
          .compareTo(a.createdAt)); // Assuming 'createdAt' is a DateTime field
    return Obx(() => Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: const HeadText(
              text: 'Orders',
              textSize: 18,
              textWeight: FontWeight.w700,
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  size: 25,
                )),
            backgroundColor: AppColors.secondaryBackground,
            elevation: 0,
          ),
          body: ordersController.isLoading.value
              ? const Center(child: CupertinoActivityIndicator())
              : sortedOrdersList.isEmpty
                  ? Center(
                      child: ParaText(
                        text: 'No orders found',
                        textSize: 16,
                        textColor: AppColors.primaryBlack,
                      ),
                    )
                  : ListView.builder(
                      itemCount: sortedOrdersList.length,
                      itemBuilder: (context, index) {
                        final order = sortedOrdersList[index];
                        final address =
                            ordersController.addressMap[order.addressId];

                        // Trigger fetching the address if not loaded yet
                        if (address == null &&
                            !(ordersController
                                    .loadingAddresses[order.addressId] ??
                                false)) {
                          ordersController
                              .fetchUserAddressById(order.addressId);
                        }

                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(
                                Routes.orderDetails,
                                arguments: order,
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    HeadText(
                                      text: "#${order.orderId}",
                                      textSize: 13,
                                      textWeight: FontWeight.w600,
                                    ),
                                    Row(
                                      children: [
                                        ParaText(
                                          text: order.orderStatus
                                              .toString()
                                              .split(".")
                                              .last,
                                          textSize: 14,
                                          textColor: order.orderStatus
                                                      .toString()
                                                      .split(".")
                                                      .last ==
                                                  "cancelled"
                                              ? Colors.red
                                              : AppColors.primaryBlack,
                                        ),
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.check_circle,
                                          color: AppColors.TertiaryGreen,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Obx(() {
                                  return ordersController.loadingAddresses[
                                              order.addressId] ==
                                          true
                                      ? const Center(
                                          child: CupertinoActivityIndicator(),
                                        )
                                      : ParaText(
                                          isTextOverflow: false,
                                          text: address == null
                                              ? 'No Address Given'
                                              : [
                                    '${address.platNo}',
                                    '${address.landmark?.isNotEmpty == true ? address.landmark : ''}',
                                    '${address.street}',
                                    '${address.city}',
                                    '${address.state} - ${address.zipCode}',
                                  ]
                                      .where((field) => field.isNotEmpty)
                                      .join(', '),
                                          // ? 'No Address Given'
                                          // : '${address.country}, ${address.state}, ${address.city}, ${address.street}, ${address.platNo},${address.zipCode}',
                                          textSize: 14,
                                          textColor: AppColors.secondaryBlack,
                                        );
                                }),

                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    ParaText(
                                      text:
                                          '\$${(order.totalPrice['totalAmount']).toStringAsFixed(2)}',
                                      textSize: 14,
                                      textColor: AppColors.secondaryBlack,
                                    ),
                                    // Icon(
                                    //   Icons.arrow_forward_ios,
                                    //   size: 16,
                                    //   color: AppColors.secondaryBlack,
                                    // ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                const DottedLine(
                                  lineLength: 5,
                                  lineSpacing: 4,
                                ),
                                const SizedBox(height: 16),
                                ParaText(
                                  text:
                                      Globals.formatTimestamp(order.createdAt),
                                  textSize: 14,
                                  textColor: AppColors.primaryBlack,
                                ),
                                // const SizedBox(height: 16),
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     GestureDetector(
                                //       onTap: () {
                                //         print("Reorder button clicked");
                                //       },
                                //       child: Container(
                                //         height: 40,
                                //         width: 180,
                                //         decoration: BoxDecoration(
                                //           border: Border.all(width: 1),
                                //         ),
                                //         child: Center(
                                //           child: HeadText(
                                //             text: 'REORDER',
                                //             textSize: 14,
                                //             textColor: AppColors.primaryBlack,
                                //             textWeight: FontWeight.w700,
                                //           ),
                                //         ),
                                //       ),
                                //     ),
                                //     GestureDetector(
                                //       onTap: () {
                                //         print("Rate the delivery");
                                //       },
                                //       child: Container(
                                //         height: 40,
                                //         width: 180,
                                //         decoration: BoxDecoration(
                                //           border: Border.all(width: 1),
                                //         ),
                                //         child: Center(
                                //           child: HeadText(
                                //             text: 'RATE DELIVERY',
                                //             textSize: 14,
                                //             textColor: AppColors.primaryBlack,
                                //             textWeight: FontWeight.w700,
                                //           ),
                                //         ),
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                const Divider(
                                  color: Colors.grey,
                                  thickness: 0.8,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

          /*
                  ListView.builder(
                      itemCount: ordersController.ordersList.length,
                      itemBuilder: (context, index) {
                        final orders = ordersController.ordersList[index];
                        final address =
                            ordersController.addressMap[orders.addressId];
                        if (address == null &&
                            (ordersController
                                        .loadingAddresses[orders.addressId] ??
                                    false) ==
                                false) {
                          ordersController
                              .fetchUserAddressById(orders.addressId);
                        }

                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(
                                Routes.orderDetails,
                                arguments: orders,
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    HeadText(
                                      text: orders.orderId,
                                      textSize: 18,
                                      textWeight: FontWeight.w700,
                                    ),
                                    Row(
                                      children: [
                                        ParaText(
                                          text: orders.orderStatus
                                              .toString()
                                              .split(".")
                                              .last,
                                          textSize: 14,
                                          textColor: AppColors.primaryBlack,
                                        ),
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.check_circle,
                                          color: AppColors.TertiaryGreen,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                ordersController.loadingAddresses[
                                            orders.addressId] ==
                                        true
                                    ? const Center(
                                        child: CupertinoActivityIndicator(),
                                      )
                                    : address == null
                                        ? ParaText(
                                            text: 'No Address Given',
                                            textSize: 14,
                                            textColor: AppColors.secondaryBlack,
                                          )
                                        : ParaText(
                                            text:
                                                '${address.country}, ${address.state}, ${address.city}, ${address.street}, ${address.platNo}',
                                            textSize: 14,
                                            textColor: AppColors.secondaryBlack,
                                          ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    ParaText(
                                      text:
                                          '\$${orders.totalPrice['totalAmount']}',
                                      textSize: 14,
                                      textColor: AppColors.secondaryBlack,
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: AppColors.secondaryBlack,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                const DottedLine(
                                  lineLength: 5,
                                  lineSpacing: 4,
                                ),
                                const SizedBox(height: 16),
                                ParaText(
                                  text:
                                      Globals.formatTimestamp(orders.createdAt),
                                  textSize: 14,
                                  textColor: AppColors.primaryBlack,
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        print("Reorder button clicked");
                                      },
                                      child: Container(
                                        height: 40,
                                        width: 180,
                                        decoration: BoxDecoration(
                                            border: Border.all(width: 1)),
                                        child: Center(
                                          child: HeadText(
                                            text: 'REORDER',
                                            textSize: 14,
                                            textColor: AppColors.primaryBlack,
                                            textWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        print("rate the delivery");
                                      },
                                      child: Container(
                                        height: 40,
                                        width: 180,
                                        decoration: BoxDecoration(
                                            border: Border.all(width: 1)),
                                        child: Center(
                                          child: HeadText(
                                            text: 'RATE DELIVERY',
                                            textSize: 14,
                                            textColor: AppColors.primaryBlack,
                                            textWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(color: AppColors.primaryBlack),
                                TextButton(
                                  onPressed: () {
                                    print("View more orders clicked");
                                  },
                                  child: ParaText(
                                    text: 'VIEW MORE ORDERS',
                                    textSize: 14,
                                    textColor: AppColors.primaryGreen,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        */
        ));
  }
}

class DottedLine extends StatelessWidget {
  final double lineLength;
  final double lineSpacing;

  const DottedLine({
    super.key,
    required this.lineLength,
    required this.lineSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double containerWidth = constraints.maxWidth;
        int numDots = (containerWidth / (lineLength + lineSpacing)).floor();

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(
            numDots,
            (index) => Container(
              margin: EdgeInsets.only(right: lineSpacing),
              width: lineLength,
              height: 1,
              color: AppColors.tertiary,
            ),
          ),
        );
      },
    );
  }
}
