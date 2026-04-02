// Import statements
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class LevelsController extends GetxController {
  var levels = <Levels>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchLevels();
  }

  Future<void> fetchLevels() async {
    await TokenManager().loadToken();
    try {
      String token = TokenManager().token;
      final response = await http.get(
        Uri.parse('${apiUrlconst}levels?from_mobile=1'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<Levels> levelsList = levelsFromJson(response.body);

        levels.assignAll(levelsList);
      } else {
        print('Failed to fetch Levels. Status code: ${response.statusCode}');
        print('fetch Levels. Status code: ${response.body}');
      }
    } catch (error) {
      print('Error fetching Levels: $error');
    }
  }
}

List<Levels> levelsFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is List) {
    return jsonData.map((item) => Levels.fromJson(item)).toList();
  } else if (jsonData is Map<String, dynamic>) {
    return [Levels.fromJson(jsonData)];
  } else {
    throw Exception('Unexpected JSON format');
  }
}
