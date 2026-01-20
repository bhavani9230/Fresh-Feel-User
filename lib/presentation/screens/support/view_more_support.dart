import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/support_controller.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

import '../../../controllers/orders_controller.dart';
import '../../../globals/globals.dart';
import '../../../routes/routes.dart';
import '../../widgets/paraText.dart';
import '../../widgets/queries_cards.dart';

class ViewMoreSupport extends StatefulWidget {
  const ViewMoreSupport({super.key});

  @override
  State<ViewMoreSupport> createState() => _ViewMoreSupportState();
}

class _ViewMoreSupportState extends State<ViewMoreSupport> {
  final SupportController _controller = Get.find<SupportController>();
  final OrdersController ordersController = Get.find<OrdersController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: true,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.chevron_left, size: 32),
          ),
          title: HeadText(
            text: 'My Orders',
            textSize: 18,
            textWeight: FontWeight.w700,
          ),
        ),
        body: Obx(() {
          final sortedOrdersList = List.from(ordersController.orders)
            ..sort(
                    (a, b) => b.createdAt.compareTo(a.createdAt)); // Safe sorting

          if (_controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (_controller.queries.isEmpty) {
            return Center(child: Text('No queries found.'));
          } else {
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.black.withOpacity(0.5),
                      //     spreadRadius: 1,
                      //     blurRadius: 4,
                      //     offset: Offset(0, -4),
                      //   ),
                      //   BoxShadow(
                      //     color: Colors.grey.withOpacity(0.5),
                      //     spreadRadius: 1,
                      //     blurRadius: 4,
                      //     offset: Offset(0, 4),
                      //   ),
                      // ],
                    ),
                    child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: sortedOrdersList.length,
                      itemBuilder: (context, index) {
                        final order = sortedOrdersList[index];
                        return InkWell(
                          onTap: () {
                            // Get.toNamed(
                            //   Routes.orderDetails,
                            //   arguments: order,
                            // );
                          },
                          child: Card(
                            color: AppColors.background,
                            elevation: 0.2,
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      HeadText(
                                        text: '#${order.orderId}',
                                        textSize: 14,
                                        textWeight: FontWeight.w600,
                                        textColor: AppColors.secondaryGreen,
                                      ),
                                      // Row(
                                      //   children: [
                                      //     ParaText(
                                      //       text: order
                                      //           .orderStatus
                                      //           .toString()
                                      //           .split(".")
                                      //           .last,
                                      //       textSize: 14,
                                      //       textColor: order
                                      //                   .orderStatus
                                      //                   .toString()
                                      //                   .split(
                                      //                       ".")
                                      //                   .last ==
                                      //               "cancelled"
                                      //           ? Colors.red
                                      //           : AppColors
                                      //               .primaryBlack,
                                      //     ),
                                      //     const SizedBox(
                                      //         width: 4),
                                      //     Icon(
                                      //       Icons.check_circle,
                                      //       color: AppColors
                                      //           .TertiaryGreen,
                                      //       size: 16,
                                      //     ),
                                      //   ],
                                      // ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      ParaText(
                                        text: Globals.formatTimestamp(
                                            order.createdAt),
                                        textSize: 14,
                                        textColor: AppColors.primaryBlack,
                                      ),
                                      IconButton(
                                          onPressed: () {
                                            Get.toNamed(Routes.orderSupport,
                                                arguments: order.orderId);
                                          },
                                          icon: Icon(
                                            Icons.support_agent,
                                            size: 28,
                                            color: AppColors.primaryGreen,
                                          ))
                                    ],
                                  ),
                                  // Divider(
                                  //   color: Colors.grey,
                                  //   thickness: 0.6,
                                  // ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}
