import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';

import '../../widgets/tokenmanager.dart';

class UpdateUserLanguage {
  Future<void> updateUserLanguage(int langID) async {
    String token = TokenManager().token;
    try {
      String endpoint = '${apiUrlconst}users/update-language/$langID';

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
      var response = await http.patch(Uri.parse(endpoint), headers: headers);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('User preferences updated successfully');
      } else {
        print(
            'Failed to update user preferences. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (error) {
      print('Error: $error');
    }
  }
}
