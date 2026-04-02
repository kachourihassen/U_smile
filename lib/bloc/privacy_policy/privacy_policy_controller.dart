import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'dart:convert';

import 'package:usmile/bloc/privacy_policy/privacy_policy_model.dart';

class PrivacyPolicyController extends GetxController {
  final String baseUrl = '${apiUrlconst}privacy-policies';
  var conditionsList = <PrivacyPolicy>[].obs;
  var isLoading = false.obs;

  Future<void> fetchPrivacyPolicy(String languageCode) async {
    isLoading.value = true;

    try {
      final response = await http.get(Uri.parse('$baseUrl/$languageCode'));

      if (response.statusCode == 200) {
        dynamic jsonResponse = json.decode(response.body);

        if (jsonResponse is List) {
          conditionsList.assignAll(
            jsonResponse.map((e) => PrivacyPolicy.fromJson(e)).toList(),
          );
        } else {
          conditionsList.assignAll([PrivacyPolicy.fromJson(jsonResponse)]);
        }
      } else {
        throw Exception('Failed to load privacy policies');
      }
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
