import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/models/send_verif.dart';
import 'dart:convert';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class RegGsmRepo {
  Future<dynamic> registerUserGsm(
    String? gsm,
    String? password,
    String? passwordConfirmation,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/register');
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({
      'phone': gsm,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });

    final response = await http.post(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body.toString());

    final userModel = UserModel.fromJson(responseData);
    EmailManager().setEmail((userModel.user!.email).toString());
    PhoneManager().setPhone((userModel.user!.phone).toString());
    TokenManager().setToken((userModel.token).toString());
    IdManager().setId((userModel.user!.id).toString());
    return userModel.message;
  }

  Future<String?> sendVerificationCodeGsm(
    String? token,
    String? type,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/send-verification-code');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'type': type,
    });
    final response = await http.post(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body.toString());

    final messageverif = Verif.fromJson(responseData);
    var verifmessage = messageverif.message;
    return verifmessage;
  }

  Future<Map<String, dynamic>> verifyProfileWithGsm(
    String? token,
    String? code,
    String? gsm,
    String? type,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/verify-profile');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({"code": code, "phone": gsm, "type": "phone"});

    final response = await http.patch(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body);
    print("verify profile response : ${responseData}");
    return responseData;
  }

  Future<Map<String, dynamic>> createUserProfileGsm(
    String? token,
    String? lastName,
    String? firstName,
    String? birthDate,
    String? sex,
    String? phone,
    String? base64Image,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/create-profile');
    int currentLocal = await getCurrentLocal();

    String language = currentLocal == 0
        ? 'fr'
        : (currentLocal == 1 ? 'nl' : (currentLocal == 2 ? 'en' : 'fr'));
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
      'language': language
    };
    final body = jsonEncode({
      'last_name': lastName,
      'first_name': firstName,
      'birth_date': birthDate,
      'sex': sex,
      'phone': phone,
      'image': base64Image,
    });

    final response = await http.post(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body);

    print('Create Profile Response: $responseData');

    return responseData;
  }
}
