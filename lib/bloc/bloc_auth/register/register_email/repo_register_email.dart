import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/models/send_verif.dart';
import 'dart:convert';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class RegEmailRepo {
  Future<dynamic> registerUser(
    String? email,
    String? password,
    String? passwordConfirmation,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/register');
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({
      'email': email,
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

  Future<String> sendVerificationCode(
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

    final message = Verif.fromJson(responseData);
    print("object $responseData");
    return message.message.toString();
  }

  Future<Map<String, dynamic>> confcodeProfile(
    String? token,
    String? code,
    String? email,
    String? type,
  ) async {
    final url = Uri.parse('${apiUrlconst}users/verify-profile');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({"code": code, "email": email, "type": "email"});

    final response = await http.patch(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body);
    return responseData;
  }

  Future<Map<String, dynamic>> createUserProfileEmail(
    String? token,
    String? lastName,
    String? firstName,
    String? birthDate,
    String? sex,
    String? email,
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
      'email': email,
      'image': base64Image,
    });

    final response = await http.post(url, headers: headers, body: body);
    final responseData = jsonDecode(response.body);

    print('Create Profile Response: $responseData');

    return responseData;
  }
}
