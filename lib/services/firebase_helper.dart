import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

class FirebaseHelper {
  static Future<void> sendNotification(
      String deviceToken,
      String title,
      String body,
      ) async {
    try {
      final String accessToken = await getAccessToken();

      const String endPoint =
          'https://fcm.googleapis.com/v1/projects/notifications-7a994/messages:send';

      final Map<String, dynamic> message = {
        "message": {
          "token": deviceToken,
          "notification": {"title": title, "body": body},
        },
      };

      final response = await http.post(
        Uri.parse(endPoint),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print(
            ' Notification sent successfully -----------------------------------------------');
        print('Response body: ${response.body}');
      } else {
        print(
            ' Failed to send notification -----------------------------------------------');
        print('Status code: ${response.statusCode}');
        print('Reason phrase: ${response.reasonPhrase}');
        print('Response body: ${response.body}');
      }
    } catch (e, stack) {
      print(' Exception caught while sending notification: $e');
      print('Stack trace: $stack');
    }
  }

  static Future<String> getAccessToken() async {
    try {
      final jsonString =
      await rootBundle.loadString('assets/server_keys.json');
      final Map<String, dynamic> serverAccountJson = jsonDecode(jsonString);

      final List<String> scopes = [
        'https://www.googleapis.com/auth/firebase.messaging',
      ];

      final client = await clientViaServiceAccount(
        ServiceAccountCredentials.fromJson(serverAccountJson),
        scopes,
      );

      final accessCredentials = await obtainAccessCredentialsViaServiceAccount(
        ServiceAccountCredentials.fromJson(serverAccountJson),
        scopes,
        client,
      );

      print(' Access token retrieved successfully');
      return accessCredentials.accessToken.data;
    } catch (e, stack) {
      print(' Exception caught while getting access token: $e');
      print('Stack trace: $stack');
      rethrow; // علشان نوصله للدالة اللي فوق لو حبيت تتعامل معه هناك
    }
  }
}
