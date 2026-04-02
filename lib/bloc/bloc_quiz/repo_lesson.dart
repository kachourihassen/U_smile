import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/lesson_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class QuizLessonRepository extends GetxController {
  var quizLesson = <Lesson>[].obs;
  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchQuizLesson(int? id) async {
    await TokenManager().loadToken();

    try {
      String token = TokenManager().token;

      final response = await http.post(
        Uri.parse('${apiUrlconst}user-lessons-start/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Lesson lessons = lessonsFromJson(response.body);
        quizLesson.assignAll([lessons]);
      } else {
        print(
            'Failed to fetch Quiz Lesson. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (error) { 
      print('Error fetching Quiz Lesson: $error');
    }
  }

  Future<String> LessonResponse({
    required int course_id,
  }) async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      String endpoint = '${apiUrlconst}user-courses-reads/create';

      Map<String, dynamic> payload = {
        'course_id': course_id,
        'action': "next",
        'readed': true,
      };

      http.Response response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );
      print("object${response.body}");
      return response.body;
    } catch (error) {
      print('Error in creating lesson response: $error');
      throw error;
    }
  }

  void setData(String s) {}
}

Lesson lessonsFromJson(String str) => Lesson.fromJson(json.decode(str));
