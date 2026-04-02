import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/bloc/zipCodes/zipCodes_model.dart';

class ZipCodesApiService {
  final String apiUrl = '${apiUrlconst}zip-codes';

  // Method to fetch the zip codes from the API
  Future<List<ZipCodes>> fetchZipCodes() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        // Parse the response body and convert it to a list of ZipCodes objects
        List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => ZipCodes.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load zip codes');
      }
    } catch (e) {
      throw Exception('Error fetching zip codes: $e');
    }
  }
}
