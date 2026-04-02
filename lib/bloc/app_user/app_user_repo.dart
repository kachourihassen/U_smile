import 'dart:convert';
import 'package:usmile/bloc/constant.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/models/Appuser_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class AppuserApiService {
  Future<AppuserModel> fetchAppuser(int page) async {
    String token = TokenManager().token;
    final url = '${apiUrlconst}app-users-list?page=$page';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      return AppuserModel.fromJson(jsonData);
    } else {
      print(response.body);
      throw Exception('Failed to fetch App user data');
    }
  }
}
