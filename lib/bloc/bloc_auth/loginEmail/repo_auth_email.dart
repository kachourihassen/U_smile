import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/constant.dart';
import 'dart:convert';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class AuthRepo {
  Future<dynamic> login(String? email, String? password) async {
    final apiUrl = Uri.parse('${apiUrlconst}users/login');
    final loginData = {'email': email, 'password': password};

    final response = await http.post(
      apiUrl,
      body: json.encode(loginData),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      final userModel = UserModel.fromJson(responseData);
      final userModelid = UserModel.fromJson(responseData);
      TokenManager().setToken((userModel.token).toString());
      IdManager().setId((userModelid.user!.id).toString());
      EmailManager().setEmail((userModel.user!.email).toString());
      PhoneManager().setPhone((userModelid.user!.phone).toString());

      await saveLanguagePreference(
          userModel.user!.profile!.preferences!.language.toString());

      return userModel.message;
    } else {
      var responseError = jsonDecode(response.body.toString());

      return responseError["error"];
    }
  }

  Future<dynamic> loginemailverif(String? email, String? password) async {
    final apiUrl = Uri.parse('${apiUrlconst}users/login');
    final loginData = {'email': email, 'password': password};

    final response = await http.post(
      apiUrl,
      body: json.encode(loginData),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);

      return responseData;
    } else {
      var responseError = jsonDecode(response.body.toString());

      return responseError["error"];
    }
  }
}

Future<void> saveLanguagePreference(String language) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('language', language);

  print('Language preference saved: $language');
}

Future<String?> loadLanguagePreference() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? language = prefs.getString('language');
  return language;
}

Future<void> updateLanguagePreference(String newLanguage) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('language', newLanguage);

  print('Language preference updated to: $newLanguage');
}
