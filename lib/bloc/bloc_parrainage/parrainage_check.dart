import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class CheckLead {
  static Future<bool> checkLeadsEmail(String email) async {
    try {
      final Uri uri = Uri.parse("${apiUrlconst}check-leads");
      String token = TokenManager().token;
      final response = await http.post(
        uri,
        body: {'email': email},
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        print('API call success: ${jsonDecode(response.body)}');
        // Handle success here if needed
        return true; // Email is valid
      } else {
        print('API call failed: ${jsonDecode(response.body)}');
        return false; // Email is invalid
      }
    } catch (e) {
      print('Error during API call: $e');
      return false; // Error during API call
    }
  }

  static Future<bool> checkLeadsPhone(String phone) async {
    try {
      final Uri uri = Uri.parse("${apiUrlconst}check-leads");
      String token = TokenManager().token;
      final response = await http.post(
        uri,
        body: {'phone': phone},
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        print('API call success: ${jsonDecode(response.body)}');
        // Handle success here if needed
        return true; // Email is valid
      } else {
        print('API call failed: ${jsonDecode(response.body)}');
        return false; // Email is invalid
      }
    } catch (e) {
      print('Error during API call: $e');
      return false; // Error during API call
    }
  }
}
