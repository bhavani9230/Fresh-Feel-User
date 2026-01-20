import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:vavfoods/controllers/support_controller.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';

import '../../../constants/app_colors.dart';
import '../../../controllers/ticket_conversation_controller.dart';
import '../../../data/models/messages_model.dart';
import '../../../globals/globals.dart';

class TicketConversationScreen extends StatefulWidget {
  const TicketConversationScreen({super.key});

  @override
  State<TicketConversationScreen> createState() =>
      _TicketConversationScreenState();
}

class _TicketConversationScreenState extends State<TicketConversationScreen> {
  final TicketConversationController conversationController =
      Get.find<TicketConversationController>();
  final TicketModel ticket = Get.arguments;

  @override
  void initState() {
    super.initState();
    String ticketId = '${ticket.id}-${ticket.userId}';
    conversationController.fetchConversationStream(ticketId);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    conversationController.scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String ticketId = '${ticket.id}-${ticket.userId}';
    conversationController.fetchConversationStream(ticketId);

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const HeadText(
            text: 'Chat Support',
            textSize: 18,
            textWeight: FontWeight.bold,
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                size: 26,
              )),
        ),
        body: Container(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Messages List
                Expanded(
                  child: Obx(() {
                    if (conversationController.messages.length > 1) {
                      // Call scrollToBottom when the condition is met
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        conversationController.scrollToBottom();
                      });
                    }

                    if (conversationController.messages.isEmpty) {
                      return Center(child: Text("No messages yet"));
                    }

                    // Group messages by date
                    final groupedMessages =
                        groupMessagesByDate(conversationController.messages);

                    return ListView.builder(
                      controller: conversationController.scrollController,
                      itemCount: groupedMessages.length,
                      itemBuilder: (context, index) {
                        final dateGroup = groupedMessages.keys.elementAt(index);
                        final messages = groupedMessages[dateGroup]!;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Date header
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.grey[300],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 2.0, horizontal: 8),
                                    child: Text(
                                      formatDateHeader(dateGroup),
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Messages for this date
                            ...messages
                                .map((message) => Align(
                                      alignment: message.isFromUser
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 4),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 8),
                                        decoration: BoxDecoration(
                                          color: message.isFromUser
                                              ? Colors.blue[100]
                                              : Colors.green[100],
                                          borderRadius: message.isFromUser
                                              ? const BorderRadius.only(
                                                  topLeft: Radius.circular(12),
                                                  bottomLeft:
                                                      Radius.circular(12),
                                                  topRight: Radius.circular(4),
                                                  bottomRight:
                                                      Radius.circular(4))
                                              : const BorderRadius.only(
                                                  topLeft: Radius.circular(4),
                                                  bottomLeft:
                                                      Radius.circular(4),
                                                  topRight: Radius.circular(12),
                                                  bottomRight:
                                                      Radius.circular(12)),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  message.message,
                                                  style:
                                                      TextStyle(fontSize: 16),
                                                ),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                Text(
                                                  formatTime(message.timestamp),
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      color: Colors.grey[600]),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 8,
                                            ),

                                            message.images!.length < 1
                                                ? SizedBox.shrink()
                                                : Container(
                                                    width: 240,
                                                    height: 100,
                                                    child: ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount: message
                                                            .images!.length,
                                                        itemBuilder:
                                                            (context, index) =>
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          6.0),
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () =>
                                                                        Get.to(() =>
                                                                            FullScreenImageScreen(
                                                                              imageUrl: message.images![index],
                                                                              ticketId: ticketId,
                                                                            )),
                                                                    child:
                                                                        Container(
                                                                      height:
                                                                          80,
                                                                      width:
                                                                          100,
                                                                      child:
                                                                          CachedNetworkImage(
                                                                        imageUrl:
                                                                            message.images![index],
                                                                        fit: BoxFit
                                                                            .fill, // To ensure images are not stretched
                                                                        placeholder:
                                                                            (context, url) =>
                                                                                Center(
                                                                          child:
                                                                              CircularProgressIndicator(),
                                                                        ),
                                                                        errorWidget: (context,
                                                                                url,
                                                                                error) =>
                                                                            Icon(Icons.error),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                )),
                                                  )
                                            //     : message.images!.length == 1
                                            //         ? Container(
                                            //             width: 80,
                                            //             height: 80,
                                            //             child:
                                            //                 CachedNetworkImage(
                                            //               imageUrl: message
                                            //                   .images![0],
                                            //               fit: BoxFit
                                            //                   .cover, // To ensure images are not stretched
                                            //               placeholder:
                                            //                   (context, url) =>
                                            //                       Center(
                                            //                 child:
                                            //                     CircularProgressIndicator(),
                                            //               ),
                                            //               errorWidget: (context,
                                            //                       url, error) =>
                                            //                   Icon(Icons.error),
                                            //             ),
                                            //           )
                                            //         : Container(
                                            //             padding:
                                            //                 const EdgeInsets
                                            //                     .symmetric(
                                            //                     vertical: 8.0),
                                            //             child: GridView.builder(
                                            //               shrinkWrap:
                                            //                   true, // Ensures the GridView takes up only as much space as required
                                            //               physics:
                                            //                   NeverScrollableScrollPhysics(), // Disable scrolling inside this grid
                                            //               gridDelegate:
                                            //                   SliverGridDelegateWithFixedCrossAxisCount(
                                            //                 crossAxisCount: message
                                            //                             .images!
                                            //                             .length <
                                            //                         2
                                            //                     ? message
                                            //                             .images!
                                            //                             .length *
                                            //                         2
                                            //                     : message
                                            //                         .images!
                                            //                         .length, // For more than 2 images, use 4 columns (to avoid clutter)
                                            //                 crossAxisSpacing: message
                                            //                             .images!
                                            //                             .length <
                                            //                         3
                                            //                     ? 8.0 // Less spacing for fewer images
                                            //                     : 16.0, // Default spacing for 4 images or more
                                            //                 mainAxisSpacing: message
                                            //                             .images!
                                            //                             .length <
                                            //                         3
                                            //                     ? 8.0
                                            //                     : 16.0, // Less spacing for fewer images
                                            //                 childAspectRatio:
                                            //                     1.0, // Ensure square aspect for images
                                            //               ),
                                            //               itemCount: message
                                            //                   .images!.length,
                                            //               itemBuilder:
                                            //                   (context, index) {
                                            //                 return GestureDetector(
                                            //                   onTap: () {
                                            //                     Get.to(() =>
                                            //                         FullScreenImageScreen(
                                            //                           imageUrl:
                                            //                               message
                                            //                                   .images![index],
                                            //                           ticketId:
                                            //                               ticketId,
                                            //                         ));
                                            //                   },
                                            //                   child: Container(
                                            //                     width: 100,
                                            //                     height: 100,
                                            //                     child:
                                            //                         CachedNetworkImage(
                                            //                       imageUrl: message
                                            //                               .images![
                                            //                           index],
                                            //                       fit: BoxFit
                                            //                           .cover, // To ensure images are not stretched
                                            //                       placeholder:
                                            //                           (context,
                                            //                                   url) =>
                                            //                               Center(
                                            //                         child:
                                            //                             CircularProgressIndicator(),
                                            //                       ),
                                            //                       errorWidget: (context,
                                            //                               url,
                                            //                               error) =>
                                            //                           Icon(Icons
                                            //                               .error),
                                            //                     ),
                                            //                   ),
                                            //                 );
                                            //               },
                                            //             ),
                                            //           ),
                                          ],
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ],
                        );
                      },
                    );
                  }),
                ),

                // Message Input and Send Button
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, right: 8, top: 2, bottom: 16),
                  child: Row(
                    children: [
                      // Text Input Field
                      Expanded(
                        child: TextField(
                          controller: conversationController.messageController,
                          decoration: InputDecoration(
                            hintText: "Type a message...",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),

                      // Send Button
                      IconButton(
                        icon: Icon(Icons.send, color: AppColors.primaryGreen),
                        onPressed: () {
                          if (conversationController.messageController.text
                              .trim()
                              .isNotEmpty) {
                            conversationController.sendMessage(
                                ticketId,
                                conversationController.messageController.text
                                    .trim(),
                                []);
                            conversationController.messageController.clear();
                            conversationController.scrollToBottom();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Map<String, List<MessageModel>> groupMessagesByDate(
      List<MessageModel> messages) {
    final Map<String, List<MessageModel>> groupedMessages = {};
    for (var message in messages) {
      final dateKey =
          DateFormat('yyyy-MM-dd').format(message.timestamp.toDate());
      if (groupedMessages.containsKey(dateKey)) {
        groupedMessages[dateKey]!.add(message);
      } else {
        groupedMessages[dateKey] = [message];
      }
    }
    return groupedMessages;
  }

  String formatDateHeader(String dateKey) {
    final today = DateTime.now();
    final messageDate = DateTime.parse(dateKey);

    if (DateUtils.isSameDay(today, messageDate)) {
      return "Today";
    } else if (today.year == messageDate.year) {
      return DateFormat('dd-MM').format(messageDate);
    } else {
      return DateFormat('dd-MM-yyyy').format(messageDate);
    }
  }

  String formatTime(Timestamp timestamp) {
    DateTime dateTime = timestamp.toDate(); // Convert Timestamp to DateTime
    return DateFormat('HH:mm')
        .format(dateTime); // Format DateTime to 24-hour time
  }
}

class FullScreenImageScreen extends StatelessWidget {
  final String imageUrl;
  final String ticketId;

  const FullScreenImageScreen({required this.imageUrl, required this.ticketId});

  @override
  Widget build(BuildContext context) {
    final ticketConversationController =
        Get.find<TicketConversationController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text("Image Preview"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Center(
            child: InteractiveViewer(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.background,
        child: Icon(
          Icons.download,
          color: AppColors.primaryGreen,
        ),
        onPressed: () async {
          ticketConversationController.downloadImage(
              imageUrl, ticketId, context);
        },
      ),
    );
  }
}
