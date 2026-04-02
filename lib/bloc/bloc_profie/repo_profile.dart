// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/send_verif.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class UpdateProfileStep1ApiService {
  final String apiUrl = '${apiUrlconst}users/update-profile-step-one/306';
  Future<dynamic> updateUserProfile(
    String? lastName,
    String? firstName,
    String? birthDate,
    String? sex,
  ) async {
    await TokenManager().loadToken();
    String token = TokenManager().token;
    try {
      final response = await http.patch(Uri.parse(apiUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            'last_name': lastName,
            'first_name': firstName,
            'birth_date': birthDate,
            'sex': sex,
          }));

      if (response.statusCode == 200) {
        print('API Done: ${response.statusCode}');
        final responseData = jsonDecode(response.body.toString());
        final result = Verif.fromJson(responseData);
        return result.message;
      } else {
        print('API Error: ${response.statusCode}');
        return response.statusCode;
      }
    } catch (e) {
      print('API Exception: $e');
      return null;
    }
  }

  /////////////////////Adress
  ///
  ///
  ///
  Future<dynamic> updateUserProfileAdress(
    String? habitation_type,
    String? number,
    String? stage,
    String? box,
    int? zip_code_id,
    String? address,
  ) async {
    await TokenManager().loadToken();
    String token = TokenManager().token;
    try {
      final response = await http.patch(
          Uri.parse("${apiUrlconst}users/update-profile-step-two/1"),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            'habitation_type': habitation_type,
            'number': number,
            'stage': stage,
            'box': box,
            'zip_code_id': zip_code_id,
            'address': address,
          }));

      if (response.statusCode == 200) {
        print('API Done: ${response.statusCode}');
        final responseData = jsonDecode(response.body.toString());
        final result = Verif.fromJson(responseData);
        return result.message;
      } else {
        print('API Error: ${response.statusCode}');
        print(
            'API Error: ///////////////////////////////====> ${response.body}');
        return response.statusCode;
      }
    } catch (e) {
      print('API Exception: $e');
      return null;
    }
  }
  /////////////////////////////////////////// CIN
  ///
  ///

  Future<dynamic> uploadImages(
    String? cinRectoImageBase64,
    String? cinVersoImageBase64,
    String? selfieImageBase64,
    String? cin,
  ) async {
    await TokenManager().loadToken();
    String token = TokenManager().token;

    final response = await http.patch(
      Uri.parse("${apiUrlconst}users/update-profile-step-three/6"),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },
      body: jsonEncode({
        'cin_recto': cinRectoImageBase64,
        'cin_verso': cinVersoImageBase64,
        'selfie': selfieImageBase64,
        'cin': cin,
      }),
    );
    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body.toString());
      final result = Verif.fromJson(responseData);
      print("FZED>>>>>>>>>>>>>>>>>>>>>>>>>>>>$responseData");
      return result.message;
    } else {
      print("API Error: ${response.statusCode}");
      try {
        final responseData = jsonDecode(response.body.toString());
        final result = Verif.fromJson(responseData);
        return result.message;
      } catch (e) {
        print("Non-JSON response: ${response.body}");
      }
    }
  }
  /////////////////////////////////////////// iban & bic
  ///
  ///
  ///

  Future<dynamic> updateUserProfileibanbic(
    String? iban,
    String? bic,
  ) async {
    await TokenManager().loadToken();
    String token = TokenManager().token;
    try {
      final response = await http.patch(
          Uri.parse("${apiUrlconst}users/update-profile-step-four/1"),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            'iban': iban,
            'bic': bic,
          }));

      if (response.statusCode == 200) {
        print('API Done: ${response.statusCode}');
        final responseData = jsonDecode(response.body.toString());
        final result = Verif.fromJson(responseData);
        return result.message;
      } else {
        print('API Error: ${response.statusCode}');
        print('API Error: //////////////////////////====> ${response.body}');
        return response.statusCode;
      }
    } catch (e) {
      print('API Exception: $e');
      return null;
    }
  }

  /////////////////////////////////////////// Update image
  ///
  ///
  ///

  Future<http.Response> uploadImage(
      String userToken, String base64Image) async {
    const url = '${apiUrlconst}users/update-picture/1';

    try {
      final response = await http.patch(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $userToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'image': base64Image}),
      );
      // print("======> ${response.body} ");
      return response;
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
