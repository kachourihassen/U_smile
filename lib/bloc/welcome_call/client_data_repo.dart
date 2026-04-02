import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/client_data_model.dart';

class ClientDataApiService {
  Future<ClientData> fetchClientData() async {
    final response = await http.get(
        Uri.parse("${apiUrlconst}u-care/clients/required-static-client-data"));

    if (response.statusCode == 200) {
      return ClientData.fromJson(json.decode(response.body));
    } else {
      print(response.body);
      throw Exception('Failed to load client data');
    }
  }
}
