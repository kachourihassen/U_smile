import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/currencie_exchange_model.dart';
import 'package:usmile/models/exchange_money.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class UcoinsExchangeApiService {
  Future<MoneyExchange> performWireExchange(double? transactionAmount) async {
    String token = TokenManager().token;
    final url = Uri.parse('${apiUrlconst}transactions/debit/wire-exchange');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = json.encode({
      'transaction_amount': transactionAmount,
      'currency_id': 1,
    });

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      // Successful response
      print('Wire exchange successful');
      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');
      return MoneyExchange.fromJson(json.decode(response.body));
    } else {
      // Handle error
      print('Wire exchange failed');
      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');
       return MoneyExchange.fromJson(json.decode(response.body));
    }
  }

  Future<Currencie> getcurrenciesexchange() async {
    final url = Uri.parse('${apiUrlconst}last-currencies-exchange/1');
    await TokenManager().loadToken();
    String token = TokenManager().token;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.get(url, headers: headers);
    if (response.statusCode == 200) {
      var currencie = Currencie.fromJson(json.decode(response.body));
      UcoinsManager().setUcoins((currencie.uCoins).toString());
      DeviseManager().setDevise((currencie.devise).toString());

      return Currencie.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load currencies exchange');
    }
  }
}
