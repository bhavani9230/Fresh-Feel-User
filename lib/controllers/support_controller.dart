import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/data/models/query_model.dart';
import 'package:vavfoods/data/models/ticket_model.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

class SupportController extends GetxController {
  final ProductRepository productRepository;
  SupportController({required this.productRepository});

  var queries = <QueryModel>[].obs;
  var isLoading = true.obs;
  TextEditingController queryText = TextEditingController();

  var result = ''.obs;
  var messageResult = false.obs;

  //pick image
  final ImagePicker imagePicker = ImagePicker();
  RxList<XFile> selectedImages = <XFile>[].obs;
  RxList<Uint8List> webImageBytesList = <Uint8List>[].obs;
  RxList<String> uploadedImageUrl = <String>[].obs;
  final FirebaseStorage firebaseStorage = FirebaseStorage.instance;

  final TicketsController ticketsController = Get.find<TicketsController>();

  @override
  void onInit() {
    super.onInit();
    fetchQueries();
  }

  // void addImage(String imagePath) {
  //   selectedImages.add(imagePath);
  // }
  //
  // void removeImage(int index) {
  //   selectedImages.removeAt(index);
  // }

  Future<void> fetchQueries() async {
    try {
      isLoading.value = true;
      queries.value = await productRepository.fetchDefaultQueries();
    } finally {
      isLoading.value = false;
    }
  }

  void showPickDialog() {
    Get.defaultDialog(
      title: "Choose Image",
      middleText: "Pick an image from the camera or gallery",
      actions: [
        ElevatedButton(
          onPressed: () {
            pickImage("Camera"); // Call pickImage for Camera
            Get.back(); // Close the dialog
          },
          child: const HeadText(text: 'Camera'),
        ),
        ElevatedButton(
          onPressed: () {
            pickMultipleImages(); // Call pickImages for Gallery
            Get.back(); // Close the dialog
          },
          child: const HeadText(text: 'Gallery'),
        ),
      ],
    );
  }

  // Method to pick a single image from Camera
  Future<void> pickImage(String sourceType) async {
    if (selectedImages.length >= 4) {
      // If there are already 4 images, show a message and return
      CustomToast.showError('You can only select up to 4 images.');
      return;
    }
    XFile? image;
    if (kIsWeb) {
      // Web doesn't support Camera API directly
      Get.snackbar(
        "Unsupported",
        "Camera is not supported on web.",
        snackPosition: SnackPosition.BOTTOM,
      );
      // Display the alert dialog as well
      showDialog(
        context: Get.context!, // Ensure you use a valid context from Get
        builder: (context) => AlertDialog(
          title: Text("Unsupported"),
          content: Text("Camera is not supported on web."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    } else {
      // Mobile Camera selection
      image = await imagePicker.pickImage(
          source: ImageSource.camera, imageQuality: 40);
      if (image != null && selectedImages.length < 4) {
        selectedImages.add(image);
      }
    }
  }

  // Method to pick multiple images (web and mobile from gallery)
  Future<void> pickMultipleImages() async {
    if (selectedImages.length >= 4) {
      // If there are already 4 images, show a message and return
      CustomToast.showError('You can only select up to 4 images.');
      return;
    }
    List<XFile>? images = await imagePicker.pickMultiImage(imageQuality: 40);
    if (images != null && images.isNotEmpty) {
      int remainingSlots = 4 - selectedImages.length;
      if (images.length > remainingSlots) {
        // If more than the remaining slots are selected, show an error
        CustomToast.showError(
            'You can only select up to $remainingSlots more images.');
        return;
      }
      if (kIsWeb) {
        for (var image in images) {
          final bytes = await image.readAsBytes();
          webImageBytesList.add(bytes);
        }
        selectedImages.addAll(images);
      } else {
        selectedImages.addAll(images);
      }
    }
  }

  void removeSelectedImages(int index) {
    if (kIsWeb) {
      webImageBytesList.removeAt(index);
      selectedImages.removeAt(index);
      print("webbytes = ${webImageBytesList.length}");
      print("selectedImages = ${selectedImages.length}");
    } else {
      selectedImages.removeAt(index);
    }
    update(); // Update the UI after removing the image
  }

  Future<void> postTicket(List<XFile> images) async {
    isLoading.value = true;
    if (queryText.text.trim().isNotEmpty && Globals.userId!.isNotEmpty) {
      final ticket = TicketModel(
        id: '', // Firestore will generate ID
        userId: Globals.userId!,
        title: queryText.text.trim(),
        status: 'Not Opened',
        createdDate: Timestamp.now(),
      );

      try {
        final ticketId = await productRepository.postTicket(ticket, images);
        final String displayedTicketId = ticketId.split('-').first;
        result.value = 'Ticket posted with ID: $displayedTicketId';
        queryText.text = '';
        selectedImages.clear();
        webImageBytesList.clear();
        ticketsController.fetchUserTickets();
        CustomToast.showSuccess(
            'Ticket Raised, Ticket posted with ID: $displayedTicketId');
      } catch (e) {
        CustomToast.showError('Error, Failed to post ticket: $e');
        print('Error posting ticket: $e');
      } finally {
        isLoading.value = false; // End loading
      }
    } else {
      CustomToast.showError('Validation, Query field cannot be empty');
      isLoading.value = false;
    }
  }

  Future<void> postOrderTicket(List<XFile> images, String orderId) async {
    isLoading.value = true;
    if (queryText.text.trim().isNotEmpty && Globals.userId!.isNotEmpty) {
      final ticket = TicketModel(
        id: '', // Firestore will generate ID
        userId: Globals.userId!,
        title: queryText.text.trim(),
        status: 'Not Opened',
        createdDate: Timestamp.now(),
        orderId: orderId,
      );

      try {
        final ticketId = await productRepository.postTicket(ticket, images);
        final String displayedTicketId = ticketId.split('-').first;
        result.value = 'Ticket posted with ID: $displayedTicketId';
        queryText.text = '';
        selectedImages.clear();
        webImageBytesList.clear();
        ticketsController.fetchUserTickets();
        CustomToast.showSuccess(
            'Ticket Raised, Ticket posted with ID: $displayedTicketId');
      } catch (e) {
        CustomToast.showError('Error, Failed to post ticket: $e');
        print('Error posting ticket: $e');
      } finally {
        isLoading.value = false; // End loading
      }
    } else {
      CustomToast.showError('Validation, Query field cannot be empty');
      isLoading.value = false;
    }
  }
}
