import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class CreateTicketApiService {
  Future<http.Response> createTicket({
    required String subject,
    required String description,
    List<String>? attachments,
  }) async {
    String bearerToken = TokenManager().token;
    final String url = "${apiUrlconst}u-care/users/create-ticket";

    final Map<String, dynamic> body = {
      "subject": subject,
      "description": description,
      "attachments": attachments ?? [],
    };

    final response = await http.post(
      Uri.parse(url),
      body: jsonEncode(body),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $bearerToken',
      },
    );

    return response;
  }
}
