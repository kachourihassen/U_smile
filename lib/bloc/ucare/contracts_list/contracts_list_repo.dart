import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/contracts_list_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class GetContractsApiService {
  Future<List<ContractsList>> getContracts() async {
    final bearerToken = TokenManager().token;
    final url = Uri.parse('${apiUrlconst}u-care/users/get-usell-contracts');

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $bearerToken',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => ContractsList.fromJson(json)).toList();
    } else {
      print('Response body: ${response.body}');
      throw Exception('Failed to load contracts');
    }
  }
}
