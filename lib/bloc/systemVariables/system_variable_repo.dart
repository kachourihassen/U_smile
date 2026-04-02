import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';

import '../../models/system_variable.dart';

class SystemVariableService {
  Future<SystemVariable> fetchSystemVariable() async {
    final response = await http.get(Uri.parse("${apiUrlconst}system-variable"));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      print("system variable success");
      return SystemVariable.fromJson(data);
    } else {
      throw Exception('Failed to load system variable');
    }
  }
}
