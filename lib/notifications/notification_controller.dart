import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:vavfoods/globals/globals.dart';

class NotificationController {
  Future<String> getAccessToken() async {
    final serviceAccountJson = {
      
    };

    List<String> scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging"
    ];

    http.Client client = await auth.clientViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
    );

    // Obtain the access token
    auth.AccessCredentials credentials =
        await auth.obtainAccessCredentialsViaServiceAccount(
            auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
            scopes,
            client);

    // Close the HTTP client
    client.close();

    // Return the access token
    return credentials.accessToken.data;
  }

  Future<void> sendFCMMessage(
      String currentFCMToken, String title, String content) async {
    final String serverKey = await getAccessToken();
    final String fcmEndpoint =
        'https://fcm.googleapis.com/v1/projects/vavfoods-30f66/messages:send';
    final Map<String, dynamic> message = {
      'message': {
        'token': currentFCMToken,
        'notification': {'body': content, 'title': title},
        'data': {
          'current_user_fcm_token': currentFCMToken,
        },
      }
    };

    final http.Response response = await http.post(
      Uri.parse(fcmEndpoint),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $serverKey',
      },
      body: jsonEncode(message),
    );

    if (response.statusCode == 200) {
      print('FCM message sent successfully');
    } else {
      print('Failed to send FCM message: ${response.statusCode}');
    }
  }

  Future<void> sendFCMMessageToAll(String title, String content) async {
    final String serverKey = await getAccessToken(); // Your FCM server key
    final String fcmEndpoint =
        'https://fcm.googleapis.com/v1/projects/vavfoods-30f66/messages:send';

    final Map<String, dynamic> message = {
      'message': {
        'topic': 'all', // Send to all devices subscribed to the 'all' topic
        'notification': {'body': content, 'title': title},
        'data': {
          'current_user_fcm_token':
              'sampleToken', // You can still add custom data here
        },
      }
    };

    try {
      final response = await http.post(
        Uri.parse(fcmEndpoint),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $serverKey',
        },
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print('FCM message sent successfully');
      } else {
        print('Error sending FCM message: ${response.body}');
      }
    } catch (e) {
      print('Exception occurred: $e');
    }
  }

  Future<void> sendFCMMessageToDeliveryPartners(
      String title, String content) async {
    final String serverKey = await getAccessToken(); // Your FCM server key
    final String fcmEndpoint = 'https://fcm.googleapis.com/v1/projects/vavfoods-30f66/messages:send';

    try {
      // Retrieve all users' device tokens from Firestore
      final usersCollection = Globals.firestore.collection('deliveryPartner');
      final usersSnapshot = await usersCollection.get();

      // Extract tokens from the documents
      final List<String?> tokens = usersSnapshot.docs
          .map((doc) => doc['userDeviceToken'] as String?)
          .where((token) => token != null && token.isNotEmpty)
          .toList();

      if (tokens.isEmpty) {
        print('No tokens found in the users collection');
        return;
      }
      // Send notification to each token
      for (String? token in tokens) {
        print("Sending");
        final Map<String, dynamic> message = {
          'message': {
            'token': token, // Send notification to this FCM token
            'notification': {'body': content, 'title': title},
            'data': {
              'current_user_fcm_token': token, // Custom data (optional)
            },
          }
        };

        final response = await http.post(
          Uri.parse(fcmEndpoint),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $serverKey',
          },
          body: jsonEncode(message),
        );

        if (response.statusCode == 200) {
          print('Notification sent successfully to token: $token');
        } else {
          print('Error sending notification to token $token: ${response.body}');
        }
      }
    } catch (e) {
      print('Exception occurred: $e');
    }
  }
}
