import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:usmile/bloc/constant.dart';

class ForgetPassRepo {
  Future<dynamic> resetPasswordSendEmail(String? email) async {
    final Map<String, dynamic> requestBody = {'email': email};

    final response = await http.post(
      Uri.parse('${apiUrlconst}users/forgot-password'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestBody),
    );
    final responseData = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      return (responseData);
    } else {
      return (responseData);
    }
  }

  Future<dynamic> resetPasswordSendGsm(String? phone) async {
    final Map<String, dynamic> requestBody = {'phone': phone};

    final response = await http.post(
      Uri.parse('${apiUrlconst}users/forgot-password'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestBody),
    );
    final responseData = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      print(responseData);
      return (responseData);
    } else {
      print(responseData);
      return (responseData);
    }
  }

  Future<dynamic> verifyCode(String? code) async {
    final Map<String, dynamic> requestBody = {'code': code};

    final response = await http.post(
      Uri.parse('${apiUrlconst}users/verif-code'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestBody),
    );

    final responseData = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      return (responseData.toString());
    } else {
      return (responseData.toString());
    }
  }

  Future<dynamic> resetPassword(
      String? code, String? password, String? confirmPassword) async {
    final response = await http.post(
      Uri.parse('${apiUrlconst}users/reset-password'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'code': code,
        'password': password,
        'password_confirmation': confirmPassword,
      }),
    );
    final responseData = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      return (responseData);
    } else {
      return (responseData);
    }
  }
}
