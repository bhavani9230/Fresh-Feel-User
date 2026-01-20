import 'package:cloud_firestore/cloud_firestore.dart';

class TicketModel {
  String id;
  final String userId;
  final String title;
  final String status;
  final Timestamp? closedDate;
  final Timestamp createdDate;
  List<String>? imageUrls;
  String? orderId;

  TicketModel(
      {required this.id,
      required this.userId,
      required this.title,
      required this.status,
      required this.createdDate,
      this.closedDate,
      this.imageUrls,
      this.orderId});

  Map<String, dynamic> toMap() {
    return {
      'ticketId': id,
      'userId': userId,
      'title': title,
      'status': status,
      'closedDate': closedDate,
      'createdDate': createdDate,
      'imageUrls': imageUrls,
      if (orderId != null) 'orderId': orderId,
    };
  }

  factory TicketModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TicketModel(
      id: data['ticketId'] ?? '',
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      status: data['status'] ?? '',
      closedDate: data['closedDate'],
      createdDate: data['createdDate'] ?? Timestamp.now(),
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      orderId: data['orderId'],
    );
  }
}
