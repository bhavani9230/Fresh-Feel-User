import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/ticket_conversation_controller.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

import '../../../controllers/tickets_controller.dart';
import '../../../routes/routes.dart';

class TicketsScreen extends StatelessWidget {
  final TicketsController ticketController = Get.find<TicketsController>();
  final TicketConversationController ticketConversationController =
      Get.find<TicketConversationController>();
  String? selectedType = 'Select Type';
  @override
  Widget build(BuildContext context) {
    //String orderId = Get.arguments ?? '';
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.lightGrey,
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back)),
          title: HeadText(
            text: 'User Tickets',
            textSize: 18,
            textWeight: FontWeight.w700,
          ),
          backgroundColor: AppColors.background,
          actions: [],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            final Tickets = ticketController.filteredTickets;

            // // Sort the filtered tickets by createdDate in descending order
            // Tickets.sort((a, b) {
            //   // Ensure that closedDate is considered if present
            //   final aDate = a.closedDate ?? a.createdDate;
            //   final bDate = b.closedDate ?? b.createdDate;
            //
            //   return bDate.compareTo(aDate);
            // });

            if (Tickets.isEmpty) {
              return Center(
                child: Text('No tickets found.'),
              );
            } else {
              final groupedTickets =
                  groupTicketsByDate(ticketController.filteredTickets);
              return ListView.builder(
                itemCount: groupedTickets.length,
                itemBuilder: (context, index) {
                  // final ticket = Tickets[index];
                  final dateGroup = groupedTickets.keys.elementAt(index);
                  final tickets = groupedTickets[dateGroup]!;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.secondaryGreen,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2.0, horizontal: 8),
                              child: Text(
                                formatTicketDateHeader(
                                    dateGroup), // Format the date header
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal),
                              ),
                            ),
                          ),
                        ),
                      ),
                      ...tickets.map((ticket) => Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 4, horizontal: 8),
                            child: InkWell(
                              onTap: () async {
                                String ticketId =
                                    '${ticket.id}-${ticket.userId}';

                                // bool exists = await ticketConversationController
                                //     .isConversationExists(ticketId);
                                // print('Conversation exists: $exists');
                                // if (!exists) {
                                //   // If no conversation exists, send the initial message
                                //   await ticketConversationController
                                //       .sendMessage(
                                //           '${ticket.id}-${ticket.userId}',
                                //           ticket.title,
                                //           ticket.imageUrls!);
                                //   ticketConversationController.messageController
                                //       .clear();
                                //   ticketConversationController.scrollToBottom();
                                // }
                                Get.toNamed(Routes.conversation,
                                    arguments: ticket);
                              },
                              child: Card(
                                color: AppColors.background,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ticket.title,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Status: ${ticket.status}',
                                            style: TextStyle(
                                                fontSize: 14,
                                                color:
                                                    AppColors.secondaryGreen),
                                          ),
                                          Column(
                                            children: [
                                              Text(
                                                'Raised at: ${_formatDate(ticket.createdDate)}',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                              ),
                                              if (ticket.closedDate != null)
                                                Text(
                                                  'Updated at: ${_formatDate(ticket.closedDate!)}',
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey),
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      Divider(
                                        color: AppColors.lightGrey,
                                        thickness: 0.5,
                                      ),
                                      Text(
                                        'Ticket ID: ${ticket.id}',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.black45),
                                      ),
                                      SizedBox(height: 8),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )),
                    ],
                  );
                },
              );
            }
          }),
        ),
      ),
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
