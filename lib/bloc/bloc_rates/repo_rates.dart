import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/rate_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class CurrencyExchangeHistoryApiService {
  Future<CurrencyExchangeHistoryModel> getCurrencyExchangeHistory() async {
    String token = TokenManager().token;
    final response = await http.get(
      Uri.parse('${apiUrlconst}currencies-exchange-history'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      return CurrencyExchangeHistoryModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user details');
    }
  }

  Future<Map<String, dynamic>> getCurrencyExchangeHistor() async {
    String token = TokenManager().token;
    final response = await http.get(
      Uri.parse('${apiUrlconst}currencies-exchange-history'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Map<String, dynamic>.from(data);
    } else {
      throw Exception('Failed to fetch data');
    }
  }
}
