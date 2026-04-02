import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class LogoutApiService {
  Future<String> logoutUser() async {
    const logoutUrl = '${apiUrlconst}users/logout';
    String token = TokenManager().token;
    final headers = {'Authorization': 'Bearer $token'};
    try {
      final response = await http.post(Uri.parse(logoutUrl), headers: headers);
      if (response.statusCode == 200) {
        return "true";
      } else {
        return "false";
      }
    } catch (e) {
      return "false";
    }
  }
}
