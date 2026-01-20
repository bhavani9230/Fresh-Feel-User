import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';

import '../data/models/messages_model.dart';
import '../globals/globals.dart';

class TicketConversationController extends GetxController {
  final ProductRepository productRepository;
  TicketConversationController({required this.productRepository});

  var messages = <MessageModel>[].obs;
  TextEditingController messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    ever((messages), (newValue) {
      scrollToBottom();
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void scrollToBottom() {
    if (scrollController.hasClients) {
      // Check if the controller is attached
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> fetchConversationStream(String ticketId) async {
    productRepository
        .getConversationStream(ticketId)
        .listen((List<MessageModel> conversations) {
      messages.assignAll(conversations);
    });
  }

  Future<void> sendMessage(
      String ticketId, String content, List<String> images) async {
    final message = MessageModel(
      message: content,
      isFromUser: true,
      timestamp: Timestamp.now(),
      images: images ?? [],
    );
    await productRepository.sendMessage(ticketId, message);
  }

  Future<bool> isConversationExists(String ticketId) async {
    return productRepository.isConversationExists(ticketId);
  }

  // Method to download image
  Future<void> downloadImage(
      String imageUrl, String ticketId, BuildContext context) async {
    print('Downloading image...');

    // // Request storage permission if not granted (for Android and ios)
    // if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    //   // Request storage permission for mobile platforms (Android/iOS)
    //   PermissionStatus status = await Permission.storage.request();
    //
    //   if (!status.isGranted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text('Permission denied to save the image.')),
    //     );
    //     return;
    //   }
    // }

    try {
      // Fetch the image from the URL
      final response = await get(Uri.parse(imageUrl));
      print("${imageUrl}");

      if (response.statusCode == 200) {
        if (Platform.isAndroid) {
          //final directory = await getApplicationDocumentsDirectory();
          final fileName =
              'Image-${ticketId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
          //final filePath = "/storage/emulated/0/Download/Image-${fileName}";
          //final filePath = '${directory.path}/$fileName.jpg';

          final directory =
              Directory('/storage/emulated/0/Download/ticketImages');

          // Automatically create the 'ticketImages' folder inside the Downloads directory
          if (!await directory.exists()) {
            await directory.create(
                recursive: true); // Create the folder if it doesn't exist
          }

          final filePath = '${directory.path}/$fileName.jpg';
          final file = File(filePath);

          await file.writeAsBytes(response.bodyBytes);

          CustomToast.showSuccess('Image downloaded to $filePath');
        } else if (Platform.isIOS) {
          final directory = await getApplicationDocumentsDirectory();

          final fileName = DateTime.now().millisecondsSinceEpoch.toString();
          final filePath = '${directory.path}/$fileName.jpg';
          final file = File(filePath);

          await file.writeAsBytes(response.bodyBytes);

          CustomToast.showSuccess('Image downloaded to $filePath');
        }
        // else if (kIsWeb) {
        //
        //   // // For Flutter Web: Download the image using HTML Blob
        //   final bytes = response.bodyBytes;
        //   final blob = html.Blob([Uint8List.fromList(bytes)]);
        //   final url = html.Url.createObjectUrlFromBlob(blob);
        //   //
        //   final fileName =
        //       '${ticketId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
        //
        //   final anchor = html.AnchorElement(href: url)
        //     ..target = 'blank'
        //     ..download = fileName;
        //   anchor.click();
        //
        //   // Revoke the object URL after download
        //   html.Url.revokeObjectUrl(url);
        //
        //   // Show success message
        //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //     content: Text('Image is being downloaded...'),
        //   ));
        // }
        else {
          throw Exception('Failed to download image');
        }
      } else {
        throw Exception(
            'Failed to fetch the image. Status code: ${response.statusCode}');
      }
    } catch (e) {
      CustomToast.showError('Failed to download image: $e');
    }
  }
}
