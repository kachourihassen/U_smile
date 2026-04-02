import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/models/zip_code_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class UserService {
  Future<User> getUserDetails() async {
    await TokenManager().loadToken();
    await IdManager().loadId();
    String token = TokenManager().token;
    String id = IdManager().id;
    final url = Uri.parse('${apiUrlconst}users/user-details/$id');
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      var user = User.fromJson(json.decode(response.body));

      user.profile!.zipCodeId != null
          ? getUserZipCode(user.profile!.zipCodeId)
          : "";

      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user details');
    }
  }

  Future<Zipcode> getUserZipCode(int? id) async {
    final url = Uri.parse('${apiUrlconst}zip-codes/$id');
    final headers = {
      'Content-Type': 'application/json',
    };
    final response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      var name = Zipcode.fromJson(json.decode(response.body));
      NamezipManager().setNamezip((name.name).toString());
      RegionManager().setRegion((name.zipCode).toString());
      return Zipcode.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user zip-codes');
    }
  }

  Future<dynamic> getUserDetailsall() async {
    await TokenManager().loadToken();
    await IdManager().loadId();

    String token = TokenManager().token;
    String id = IdManager().id;
    final url = Uri.parse('${apiUrlconst}users/user-details/$id');
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
     
      return jsonDecode(response.body.toString());
    } else {
      throw Exception('Failed to load user details');
    }
  }
}
