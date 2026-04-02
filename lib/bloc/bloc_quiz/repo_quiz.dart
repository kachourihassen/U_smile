import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class QuizRepository extends GetxController {
  var quizSlides = <Slides>[].obs;
  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchQuizSlides(int id, int questContentId) async {
    await TokenManager().loadToken();

    try {
      String token = TokenManager().token;

      final response = await http.post(
        Uri.parse('${apiUrlconst}start-quiz/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'quest_content_id': questContentId}),
      );

      if (response.statusCode == 200) {
        final Slides slides = slidesFromJson(response.body);
        quizSlides.assignAll([slides]);
      } else {
        print(
            'Failed to fetch Quiz Slides. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (error) {
      print('Error fetching Quiz Slides: $error');
    }
  }
}

Slides slidesFromJson(String str) => Slides.fromJson(json.decode(str));
