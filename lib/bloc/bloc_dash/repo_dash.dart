import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/balance.dart';
import 'package:usmile/models/leadlist_model.dart';
import 'package:usmile/models/status.dart';
import 'package:usmile/models/transaction_history_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class DashRepo {
  /////// Balance ///////
  Future<List<Balance>> getBalancedash() async {
    final url = Uri.parse('${apiUrlconst}balance');
    String token = TokenManager().token;
    final response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final dynamic jsonData = jsonDecode(response.body);

      if (jsonData is List) {
        return jsonData.map((json) => Balance.fromJson(json)).toList();
      } else if (jsonData is Map<String, dynamic>) {
        return [Balance.fromJson(jsonData)];
      } else {
        throw Exception('Invalid data format');
      }
    } else {
      throw Exception('Invalid data format');
    }
  }

  /////// List Invitation ///////
  Future<List<Profile>> getLeadslistdash() async {
    try {
      final url = Uri.parse('${apiUrlconst}leads-list');
      String token = TokenManager().token;

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final dynamic jsonData = jsonDecode(response.body);

        if (jsonData['data'] is List) {
          List<dynamic> profilesData = jsonData['data'];

          return profilesData.map((json) => Profile.fromJson(json)).toList();
        } else {
          throw Exception('Invalid data format: ${jsonData['data']}');
        }
      } else {
        throw Exception(
            'HTTP request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getLeadslistdash: $e');
      throw e;
    }
  }

  /////// Transaction History  ///////
  Future<List<TransactionHistoryModel>> getTransactionHistory() async {
    final url = Uri.parse('${apiUrlconst}transactions/histories-transactions');
    String token = TokenManager().token;

    final response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body) as List<dynamic>?;

      if (jsonData != null) {
        return jsonData
            .map((json) => TransactionHistoryModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to decode histories-transactions data');
      }
    } else {
      throw Exception('Failed to load histories-transactions');
    }
  }

  /////// List Invitation fieulle ///////
  ///
  Future<List<Datastat>> getLeadslistfieulle() async {
    try {
      final url = Uri.parse('${apiUrlconst}leads-list');
      String token = TokenManager().token;

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final dynamic jsonData = jsonDecode(response.body);

        if (jsonData['data'] is List) {
          List<dynamic> profilesData = jsonData['data'];

          return profilesData.map((json) => Datastat.fromJson(json)).toList();
        } else {
          throw Exception('Invalid data format: ${jsonData['data']}');
        }
      } else {
        throw Exception(
            'HTTP request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getLeadslistdash: $e');
      throw e;
    }
  }

  //!!cancel transaction repo
  Future<bool> cancelTransaction(String transactionId) async {
    final url = Uri.parse(
        '${apiUrlconst}transactions/cancel-transaction/$transactionId');
    String userToken = TokenManager().token;

    final headers = {
      'Authorization': 'Bearer $userToken',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({'transactionId': transactionId});

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      print('Transaction cancelled successfully');
      return true;
    } else {
      print('Failed to cancel transaction. Error: ${response.statusCode}');
      return false;
    }
  }
}
