import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';

class CheckUser {
  static Future<bool> checkUserEmail(String email) async {
    try {
      final Uri uri = Uri.parse("${apiUrlconst}users/exist");

      final response = await http.post(
        uri,
        body: {'email': email},
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        print('User existance call success: ${jsonDecode(response.body)}');

        return jsonDecode(response.body);
      } else {
        print('User existance call failed: ${jsonDecode(response.body)}');
        return jsonDecode(response.body);
      }
    } catch (e) {
      print('Error during API call: $e');
      return false;
    }
  }

  static Future<bool> checkUserPhone(String phone) async {
    try {
      final Uri uri = Uri.parse("${apiUrlconst}users/exist");

      final response = await http.post(
        uri,
        body: {'phone': phone},
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        print('API call success: ${jsonDecode(response.body)}');

        return jsonDecode(response.body);
      } else {
        print('API call failed: ${jsonDecode(response.body)}');
        return jsonDecode(response.body);
      }
    } catch (e) {
      print('Error during API call: $e');
      return false;
    }
  }
}
