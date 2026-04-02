import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/mix-partner-active.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class ParrainageApiService {
  Future<String> createSponsor(
    String? email,
    String? phone,
    String? sex,
    String? lastName,
    String? firstName,
    String? dateOfBirth,
    String? language,
    List<int>? interestedIn,
  ) async {
    String token = TokenManager().token;

    final url = Uri.parse('${apiUrlconst}sponsor');
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final body = jsonEncode({
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      'sex': sex,
      'last_name': lastName,
      'first_name': firstName,
      'birth_date': dateOfBirth,
      'interested_in': interestedIn,
      'language': language,
    });

    try {
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        print(response.body);

        return ('Sponsor created successfully');
      } else {
        print(response.body);

        return ('Failed to create sponsor. Status code: ${response.statusCode}');
      }
    } catch (error) {
      return ('Error creating sponsor: $error');
    }
  }

  /////// Mix Partner ///////

  Future<List<MixPartner>> fetchMixPartnerData() async {
    String token = TokenManager().token;

    const url = '${apiUrlconst}mix-partner-active';

    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((data) => MixPartner.fromJson(data)).toList();
    } else {
      print(response.body);
      throw Exception('Failed to load data Mix Partner');
    }
  }
  /////// Ios Parrainage ///////
}

class IosController {
  Future<String> fetchUrlData() async {
    try {
      String token = TokenManager().token;
      const url = '${apiUrlconst}users/create-get-code';

      final response = await http.post(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(response.body);
        throw Exception('Failed to load data of IOS url ');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to load data');
    }
  }

  Future<String> fetchUrlDatainvite() async {
    try {
      String token = TokenManager().token;
      const url = '${apiUrlconst}users/create-get-code-app-user';

      final response = await http.post(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        print(response.body);
        throw Exception('Failed to load data of invite url ');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to load data');
    }
  }
}
