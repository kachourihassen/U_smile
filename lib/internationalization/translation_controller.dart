import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/constant.dart';

class TranslationController extends GetxController {
  final String apiUrl = '${apiUrlconst}translation/mobile';
  RxMap<String, dynamic> translations = <String, dynamic>{}.obs;
  RxString selectedLanguage = RxString('fr');

  final storage = GetStorage();

  Future<void> fetchTranslations(String languageCode) async {
    if (translations.isEmpty) {
      final savedTranslations = storage.read('translations_$languageCode');
      if (savedTranslations != null) {
        translations.assignAll(savedTranslations);
        return;
      }
    }

    final response = await http.get(Uri.parse(apiUrl));
    final data = Map<String, dynamic>.from(json.decode(response.body));
    final languageTranslations =
        data[languageCode][0]['translations'] as Map<String, dynamic>;

    translations.assignAll(languageTranslations);

    storage.write('translations_$languageCode', languageTranslations);
  }

  String translate(String key) {
    return translations[key] ?? key;
  }

  Future<void> changeLanguage(String languageCode) async {
    // Save selected language to shared preferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLanguage', languageCode);

    selectedLanguage.value = languageCode;
    await fetchTranslations(languageCode);
  }
}
