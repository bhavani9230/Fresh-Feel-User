import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/support_controller.dart';
import 'package:vavfoods/controllers/ticket_conversation_controller.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/queries_cards.dart';
import 'package:vavfoods/routes/routes.dart';

class OrderSupportScreen extends StatefulWidget {
  const OrderSupportScreen({super.key});

  @override
  State<OrderSupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<OrderSupportScreen> {
  final SupportController _controller = Get.find<SupportController>();
  final TicketConversationController ticketConversationController =
  Get.find<TicketConversationController>();
  final TicketsController ticketController = Get.find<TicketsController>();

  @override
  Widget build(BuildContext context) {
    String orderId = Get.arguments ?? '';
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            leading: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.arrow_back)),
            title: HeadText(
              text: "Order ID: #${orderId}",
              textSize: 14,
              textWeight: FontWeight.w600,
            ),
            actions: [
              ElevatedButton(
                  onPressed: () async {
                    await ticketController.getFilteredTicketsByOrderId(orderId);
                    Get.toNamed(Routes.tickets, arguments: orderId);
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
              SizedBox(
                width: 16,
              ),
            ],
          ),
          body: Obx(() {
            if (_controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            } else if (_controller.queries.isEmpty) {
              return Center(child: Text('No queries found.'));
            } else {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ListView.builder(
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
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 8.0, left: 8, right: 8, bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () async {
                                  await _controller.postOrderTicket(
                                      _controller.selectedImages, orderId);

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
                          ? _controller.webImageBytesList.length
                          : _controller.selectedImages.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Stack(
                            children: [
                              SizedBox(
                                width: 80,
                                height: 80,
                                child: kIsWeb
                                    ? Image.memory(
                                  _controller
                                      .webImageBytesList[index],
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                                    : Image.file(
                                  File(_controller
                                      .selectedImages[index].path),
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
                                        .removeSelectedImages(index);
                                  },
                                  child: const CircleAvatar(
                                    backgroundColor: Colors.red,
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
              );
            }
          })),
    );
  }
}
