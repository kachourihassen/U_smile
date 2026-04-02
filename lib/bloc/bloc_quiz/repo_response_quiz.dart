import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class ApiRepositoryQuiz {
  Future<String> createSlideResponse({
    required int slideId,
    required String responses,
    required String action,
  }) async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      String endpoint = '${apiUrlconst}slide-responses/create';

      Map<String, dynamic> payload = {
        'slide_id': slideId,
        'response': responses,
        'action': action,
      };

      http.Response response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      return response.body;
    } catch (error) {
      print('Error in creating slide response: $error');
      throw error;
    }
  }

  Future<String> createSlideResponseList({
    required int slideId,
    required List<int>? responses,
    required String action,
  }) async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      String endpoint = '${apiUrlconst}slide-responses/create';

      Map<String, dynamic> payload = {
        'slide_id': slideId,
        'response': responses,
        'action': action,
      };
      print('slide_id: $slideId');
      print('response: $responses,');
      print('action: $action,');
      http.Response response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );
      return response.body;
    } catch (error) {
      print('Error in creating slide response: $error');
      throw error;
    }
  }

  Future<String> rewardmyquest({
    required int id,
  }) async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      String endpoint = '${apiUrlconst}reward-my-quest/$id';

      http.Response response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response.body;
    } catch (error) {
      print('Error in rewardmyquest response: $error');
      throw error;
    }
  }
}
