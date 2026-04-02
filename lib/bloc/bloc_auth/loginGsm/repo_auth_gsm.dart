import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'dart:convert';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class AuthRepoGsm {
  Future<dynamic> login(String? gsm, String? password) async {
    final apiUrl = Uri.parse('${apiUrlconst}users/login');
    final loginData = {'phone': gsm, 'password': password};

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
      return userModel.message;
    } else {
      var responseError = jsonDecode(response.body.toString());
      return responseError["error"];
    }
  }
  Future<dynamic> loginverif(String? gsm, String? password) async {
    final apiUrl = Uri.parse('${apiUrlconst}users/login');
    final loginData = {'phone': gsm, 'password': password};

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
