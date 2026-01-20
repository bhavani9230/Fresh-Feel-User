import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:googleapis/admob/v1.dart';
import 'package:intl/intl.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/orders_controller.dart';
import 'package:vavfoods/controllers/ticket_conversation_controller.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/routes/routes.dart';

class OrderTicketsScreen extends StatelessWidget {
  OrderTicketsScreen({super.key});

  final TicketsController ticketsController = Get.find<TicketsController>();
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
          // final sortedOrdersList = List.from()
          //   ..sort(
          //       (a, b) => b.createdAt.compareTo(a.createdAt)); // Safe sorting

          final ordersList =
              List.from(ticketsController.ordersWithTickets) ?? [];
          if (ticketsController.ordersWithTickets.isEmpty) {
            return Center(child: Text('No orders found with tickets.'));
          } else {
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                    ),
                    child: ListView.builder(
                      // physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: ordersList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            print(
                                "/////////${ordersController.fetchOrderWithOrderId(ordersList[index])}");
                            Get.toNamed(
                              Routes.orderDetails,
                              arguments: ordersController
                                  .fetchOrderWithOrderId(ordersList[index]),
                            );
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      HeadText(
                                        text: 'Order Id: ',
                                        textColor: AppColors.primaryGreen,
                                        textSize: 14,
                                        textWeight: FontWeight.w600,
                                      ),
                                      HeadText(
                                        text: '#${ordersList[index]}',
                                        textSize: 14,
                                        textWeight: FontWeight.w600,
                                        textColor: AppColors.secondaryGreen,
                                        isTextOverflow: true,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ElevatedButton(
                                          onPressed: () {
                                            ticketsController
                                                .getFilteredTicketsByOrderId(
                                                    ordersList[index]);

                                            Get.toNamed(Routes.tickets);
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                AppColors.secondaryGreen,
                                            minimumSize: Size(100, 28),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(
                                                  8.0), // Set the border radius here
                                            ),
                                          ),
                                          child: HeadText(
                                            text: "Tickets",
                                            textSize: 14,
                                            textWeight: FontWeight.w600,
                                          )),
                                      IconButton(
                                          onPressed: () {
                                            Get.toNamed(Routes.orderSupport,
                                                arguments: ordersList[index]);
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

  Widget _buildDropdownOption(String ticketsType) {
    return GestureDetector(
      onTap: () {
        ticketsController.selectedTicketsType.value = ticketsType;
        ticketsController.toggleDropdown();
        ticketsController.applyFilter();
      },
      child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          color: ticketsController.selectedTicketsType.value == ticketsType
              ? AppColors.secondaryGreen
              : Colors.transparent,
          child: HeadText(
              text: ticketsType,
              textSize: 14,
              textColor: AppColors.background)),
    );
  }

  String _formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }

  Map<String, List<TicketModel>> groupTicketsByDate(List<TicketModel> tickets) {
    final Map<String, List<TicketModel>> groupedTickets = {};

    for (var ticket in tickets) {
      final dateKey =
          DateFormat('yyyy-MM-dd').format(ticket.createdDate.toDate());

      if (groupedTickets.containsKey(dateKey)) {
        groupedTickets[dateKey]!.add(ticket);
      } else {
        groupedTickets[dateKey] = [ticket];
      }
    }

    // Sort the dates (keys) in descending order (from today to the oldest)
    final sortedKeys = groupedTickets.keys.toList()
      ..sort((a, b) => b.compareTo(a)); // Sort keys in descending order

    // Create a new Map with sorted keys
    final sortedGroupedTickets = <String, List<TicketModel>>{};
    for (var dateKey in sortedKeys) {
      sortedGroupedTickets[dateKey] = groupedTickets[dateKey]!;
    }

    return sortedGroupedTickets;
  }

  String formatTicketDateHeader(String dateKey) {
    final today = DateTime.now();
    final ticketDate = DateTime.parse(dateKey);

    if (DateUtils.isSameDay(today, ticketDate)) {
      return "Today";
    } else if (today.year == ticketDate.year) {
      return DateFormat('dd-MM').format(ticketDate);
    } else {
      return DateFormat('dd-MM-yyyy').format(ticketDate);
    }
  }

  String formatTicketTime(Timestamp timestamp) {
    DateTime dateTime = timestamp.toDate(); // Convert Timestamp to DateTime
    return DateFormat('HH:mm')
        .format(dateTime); // Format DateTime to 24-hour time
  }
}