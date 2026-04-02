import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/welcome_call_questions_Model.dart';

class QuestionDataApiService {
  Future<WelcomeCallQuestionsModel> fetchClientData(String contractType) async {
    final uri = Uri.parse(
        "${apiUrlconst}u-care/clients/welcome-call-questions?contract_type=$contractType");
    final headers = {'Content-Type': 'application/json'};

    final response = await http.get(
      uri,
      headers: headers,
    );

    if (response.statusCode == 200) {
      return WelcomeCallQuestionsModel.fromJson(json.decode(response.body));
    } else {
      print(response.body);
      throw Exception('Failed to load Questions data');
    }
  }

  Future<String> updateUserDataQuestion({
    required String code,
    required String contractType,
    required List<Map<String, dynamic>> questionsAnswers,
  }) async {
    final url = '${apiUrlconst}u-care/clients/welcome-call-questions-answers';
    final headers = {'Content-Type': 'application/json'};
    final body = {
      'code': code,
      'contract_type': contractType,
      'questions_answers': questionsAnswers,
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );
      print(jsonEncode(body));
      if (response.statusCode == 200) {
        print('Data updated for the welcome call question successfully');
      } else {
        print(
            'Failed to update data for the welcome call question: ${response.body}');
      }
      return response.body;
    } catch (error) {
      print('Error: $error');
      throw error;
    }
  }
}
