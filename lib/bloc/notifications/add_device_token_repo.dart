import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class AddDeviceFCMToken {
  static Future<void> sendFCMToken(String fcmToken) async {
    String bearerToken = TokenManager().token;

    try {
      final Map<String, dynamic> requestBody = {
        'token': fcmToken,
      };

      final http.Response response = await http.post(
        Uri.parse("${apiUrlconst}devices"),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        print('FCM token sent successfully!');
        print('Response body: ${response.body}');
      } else {
        print('Failed to send FCM token. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('Error sending FCM token: $e');
    }
  }
}

class DeleteDeviceFCMToken {
  static Future<void> deleteFCMToken() async {
    String bearerToken = TokenManager().token;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedFcmToken = prefs.getString('fcmToken');
    print("Saved FCM TOKEN: $savedFcmToken");
    try {
      final Map<String, dynamic> requestBody = {
        'token': savedFcmToken,
      };

      final http.Response response = await http.delete(
        Uri.parse("${apiUrlconst}devices"),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 204) {
        print('FCM token deleted successfully!');
      } else {
        print(
            'Failed to delete FCM token. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('Error deleting FCM token: $e');
    }
  }
}
