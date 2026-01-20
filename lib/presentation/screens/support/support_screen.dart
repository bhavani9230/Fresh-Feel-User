import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/orders_controller.dart';
import 'package:vavfoods/controllers/support_controller.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/dotted_line.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/queries_cards.dart';
import 'package:vavfoods/routes/routes.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final SupportController _controller = Get.find<SupportController>();
  final OrdersController ordersController = Get.find<OrdersController>();
  final TicketsController ticketController = Get.find<TicketsController>();

  // get kIsWeb => null;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: true,
      child: Scaffold(
        backgroundColor: AppColors.lightGrey,
        appBar: AppBar(
            backgroundColor: AppColors.background,
            leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.chevron_left,
                  size: 32,
                )),
            actions: [],
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HeadText(
                  text: "Support",
                  textSize: 18,
                  textWeight: FontWeight.w700,
                ),
                ElevatedButton(
                    onPressed: () {
                      ticketController.getGeneralTickets();

                      Get.toNamed(Routes.tickets);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.background,
                      minimumSize: Size(100, 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            8.0), // Set the border radius here
                      ),
                    ),
                    child: HeadText(
                      text: "Tickets",
                      textSize: 14,
                      textWeight: FontWeight.w500,
                    )),
              ],
            )),
        body: Obx(() {
          final ordersList = ordersController.orders;
          // final sortedOrdersList = ordersController.orders
          //   ..sort((a, b) => b.createdAt.compareTo(a.createdAt)); //
          if (_controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (_controller.queries.isEmpty) {
            return Center(child: Text('No queries found.'));
          } else {
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: AppColors.background,
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 14.0, horizontal: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  HeadText(
                                    textColor: AppColors.primaryGreen,
                                    text: "Help Center",
                                    textSize: 16,
                                    textWeight: FontWeight.w600,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  ParaText(
                                    text: "Please get in touch and we will be",
                                    textSize: 14,
                                  ),
                                  ParaText(
                                    text: "happy to help you",
                                    textSize: 14,
                                  ),
                                ],
                              ),
                              Container(
                                  height: 110,
                                  width: 110,
                                  child:
                                      Image.asset('assets/images/support.jpg')
                                  // CachedNetworkImage(
                                  //     imageUrl:
                                  //         "https://img.freepik.com/free-vector/customer-support-flat-design-illustration_23-2148889374.jpg?t=st=1733744000~exp=1733747600~hmac=69a5669c5c700fa29d4d51b1f72a4c8a17fb98b3ca1529d02b014fae311c3a3c&w=826")
                                  )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      ordersController.isLoading.value
                          ? const Center(child: CupertinoActivityIndicator())
                          : ordersController.orders.isEmpty
                              ? Center(
                                  child: ParaText(
                                    text: 'No orders found',
                                    textSize: 16,
                                    textColor: AppColors.primaryBlack,
                                    textWeight: FontWeight.w500,
                                  ),
                                )
                              : Container(
                                  color: AppColors.background,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      children: [
                                        Container(
                                          color: AppColors.background,
                                          width: double.infinity,
                                          child: HeadText(
                                            textColor: AppColors.primaryGreen,
                                            text: 'Recent Orders',
                                            textSize: 16,
                                            textWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Divider(
                                          thickness: .6,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        ListView.builder(
                                          physics:
                                              NeverScrollableScrollPhysics(), // Disables scrolling
                                          shrinkWrap: true, //
                                          itemCount: ordersList.length <= 3
                                              ? ordersList.length
                                              : 3,
                                          itemBuilder: (context, index) {
                                            final order = ordersList[index];
                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    // Get.toNamed(
                                                    //   Routes.orderDetails,
                                                    //   arguments: order,
                                                    // );
                                                  },
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          HeadText(
                                                            text:
                                                                '#${order.orderId}',
                                                            textSize: 14,
                                                            textWeight:
                                                                FontWeight.w600,
                                                            textColor: AppColors
                                                                .secondaryGreen,
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          ParaText(
                                                            text: Globals
                                                                .formatTimestamp(
                                                                    order
                                                                        .createdAt),
                                                            textSize: 14,
                                                            textColor: AppColors
                                                                .primaryBlack,
                                                          ),
                                                          IconButton(
                                                              onPressed: () {
                                                                Get.toNamed(
                                                                    Routes
                                                                        .orderSupport,
                                                                    arguments: order
                                                                        .orderId);
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .support_agent,
                                                                size: 28,
                                                                color: AppColors
                                                                    .primaryGreen,
                                                              ))
                                                        ],
                                                      ),
                                                      Divider(
                                                        color: Colors.grey,
                                                        thickness: 0.6,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Get.toNamed(Routes.viewMoreSupport);
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              HeadText(
                                                text: 'View more',
                                                textSize: 14,
                                                textWeight: FontWeight.w500,
                                              ),
                                              SizedBox(
                                                width: 1,
                                              ),
                                              Icon(
                                                Icons.chevron_right,
                                                size: 28,
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                      SizedBox(
                        height: 4,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Container(
                    width: double.infinity,
                    child: Container(
                      color: AppColors.background,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: HeadText(
                              textColor: AppColors.primaryGreen,
                              text: 'What issue are you facing',
                              textSize: 16,
                              textWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            color: AppColors.background,
                            height: 300,
                            child: ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: _controller.queries.length,
                              itemBuilder: (context, index) {
                                final query = _controller.queries[index];
                                return InkWell(
                                    onTap: () {
                                      _controller.queryText.text = query.name;
                                    },
                                    child: QueryCard(queryModel: query));
                              },
                            ),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8.0, left: 8, right: 8, bottom: 16),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0, vertical: 4.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const SizedBox(width: 5),
                                      Expanded(
                                        // Wraps TextField and takes up remaining space
                                        child: TextField(
                                          controller: _controller.queryText,
                                          maxLines: 3,
                                          keyboardType: TextInputType.multiline,
                                          decoration: InputDecoration(
                                            hintText: 'Enter query here',
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                              vertical: 10,
                                              horizontal: 10,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                            onPressed: () async {
                                              print(
                                                  '>>>>>>>>>>>${_controller.selectedImages.length}');
                                              await _controller.postTicket(
                                                  _controller.selectedImages);

                                              Navigator.pop(context);
                                            },
                                            icon: Icon(
                                              Icons.rocket_launch_rounded,
                                              color: AppColors.primaryGreen,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              _controller.showPickDialog();
                                            },
                                            icon: Icon(
                                              Icons.add_photo_alternate,
                                              color: AppColors.primaryGreen,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(width: 5),
                                    ],
                                  ),
                                ),
                              ),
                              // Show selected images preview
                              _controller.selectedImages.isNotEmpty ||
                                      _controller.webImageBytesList.isNotEmpty
                                  ? SizedBox(
                                      height: 100,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: kIsWeb
                                            ? _controller
                                                .webImageBytesList.length
                                            : _controller.selectedImages.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  width: 80,
                                                  height: 80,
                                                  child: kIsWeb
                                                      ? Image.memory(
                                                          _controller
                                                                  .webImageBytesList[
                                                              index],
                                                          width: 80,
                                                          height: 80,
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Image.file(
                                                          File(_controller
                                                              .selectedImages[
                                                                  index]
                                                              .path),
                                                          width: 80,
                                                          height: 80,
                                                          fit: BoxFit.cover,
                                                        ),
                                                ),
                                                Positioned(
                                                  right: 0,
                                                  top: 0,
                                                  child: InkWell(
                                                    onTap: () {
                                                      _controller
                                                          .removeSelectedImages(
                                                              index);
                                                    },
                                                    child: const CircleAvatar(
                                                      backgroundColor:
                                                          Colors.red,
                                                      child: Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}
