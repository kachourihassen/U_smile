import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'dart:convert';

import 'general_conditions_model.dart';

class GeneralConditionsController extends GetxController {
  final String baseUrl = '${apiUrlconst}general-condition';
  var conditionsList = <GeneralConditions>[].obs;
  var isLoading = false.obs;

  Future<void> fetchGeneralConditions(String languageCode) async {
    isLoading.value = true;

    try {
      final response = await http.get(Uri.parse('$baseUrl/$languageCode'));

      if (response.statusCode == 200) {
        dynamic jsonResponse = json.decode(response.body);

        if (jsonResponse is List) {
          conditionsList.assignAll(
            jsonResponse.map((e) => GeneralConditions.fromJson(e)).toList(),
          );
        } else {
          conditionsList.assignAll([GeneralConditions.fromJson(jsonResponse)]);
        }
      } else {
        throw Exception('Failed to load general conditions');
      }
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
