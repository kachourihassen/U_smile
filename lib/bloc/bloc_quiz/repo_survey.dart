import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/survey.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class SurveyRepository extends GetxController {
  var survey = <Surveys>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchSurvey(int id) async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      final response = await http.get(
        Uri.parse('${apiUrlconst}surveys/$id/simple'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<Surveys> surveyList = surveysFromJson(response.body);
        if (surveyList.isNotEmpty) {
          survey.assignAll(surveyList);
        } else {
          print('Empty survey list received');
        }
      } else {
        print('Failed to fetch Survey. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching Survey: $error');
    }
  }
}

List<Surveys> surveysFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is List) {
    return jsonData.map((item) => Surveys.fromJson(item)).toList();
  } else if (jsonData is Map<String, dynamic>) {
    return [Surveys.fromJson(jsonData)];
  } else {
    throw Exception('Unexpected JSON format');
  }
}
