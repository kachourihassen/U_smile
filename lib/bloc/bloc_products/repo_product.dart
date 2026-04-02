import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/product_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class ActivityFieldApiService {
  Future<List<ActivityFields>> fetchActivityFields() async {
    try {
      String token = TokenManager().token;
      const url = '${apiUrlconst}activity-fields-partner-product';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final dynamic jsonData = jsonDecode(response.body);

        if (jsonData is List) {
          List<dynamic> activityData = jsonData;

          // Check if activityData is not null before using it
          return activityData
              .map((json) => ActivityFields.fromJson(json))
              .toList();
                } else {
          // Handle the case where jsonData is not a List
          throw Exception('Invalid data format: $jsonData');
        }
      } else {
        throw Exception(
            'HTTP request failed with status: ${response.statusCode}');
      }
    } catch (error) {
      print('Error in fetchActivityFields: $error');
      throw error;
    }
  }

  Future<String> debitProductExchange(int? productId) async {
    String token = TokenManager().token;
    final url = Uri.parse('${apiUrlconst}transactions/debit/product-exchange/');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'product_id': productId,
    });

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final transactionId = responseData['message'];
      return transactionId.toString();
    } else {
      return "Failed to debit product exchange";
    }
  }
}
