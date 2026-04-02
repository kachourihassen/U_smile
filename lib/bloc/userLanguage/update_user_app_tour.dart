import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

Future<void> updateAppTourStatus() async {
  String token = TokenManager().token;

  final String endpoint = '${apiUrlconst}users/update-app-tour';

  try {
    final response = await http.patch(
      Uri.parse(endpoint),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Response body: ${response.body}');
    if (response.statusCode == 200) {
      print('App tour status updated successfully');
    } else {
      print('Failed to update app tour status: ${response.statusCode}');
    }
  } catch (e) {
    print('Error updating app tour status: $e');
  }
}
