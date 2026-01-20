import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final bool isFromUser;
  final String message;
  final Timestamp timestamp;
  final List<String>? images;

  MessageModel({
    required this.isFromUser,
    required this.message,
    required this.timestamp,
    this.images = const [],
  });

  // Factory constructor to create a MessageModel from a DocumentSnapshot
  factory MessageModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    List<String> imagesList = List<String>.from(doc['images'] ?? []);

    return MessageModel(
      isFromUser: doc['isFromUser'],
      message: doc['message'] ?? '',
      timestamp: doc['timestamp'] ?? Timestamp.now(),
      images: imagesList,
    );
  }

  // Method to convert a MessageModel instance to a Firestore document format
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'isFromUser': isFromUser,
      'timestamp': timestamp,
      'images': images ?? [], // Default to empty list if images is null
    };
  }
}
