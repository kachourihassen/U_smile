import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/regional_ranking_model.dart';

import 'package:usmile/widgets/tokenmanager.dart';

//////////////////////// Regional Ranking ///////////////////////////
class RankingApiService {
  Future<List<RegionalRankingModel>> fetchRegionalRanking() async {
    final url = Uri.parse('${apiUrlconst}regional-ranking');
    String token = TokenManager().token;

    final headers = {
      'Authorization': 'Bearer $token',
    };
    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print(response.body);

        return jsonData
            .map((data) => RegionalRankingModel.fromJson(data))
            .toList();
      } else {
        print(
            'Failed to fetch regional ranking. Status code: ${response.statusCode}');
        return [];
      }
    } catch (error) {
      print('Error fetching regional ranking: $error');
      throw error;
    }
  }

  //////////////////////// Global Ranking ///////////////////////////
  Future<List<RegionalRankingModel>> fetchGlobalRanking() async {
    final url = Uri.parse('${apiUrlconst}global-ranking');
    String token = TokenManager().token;

    final headers = {
      'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print(response.body);

        return jsonData
            .map((data) => RegionalRankingModel.fromJson(data))
            .toList();
      } else {
        print(
            'Failed to fetch global ranking. Status code: ${response.statusCode}');
        return [];
      }
    } catch (error) {
      print('Error fetching global ranking: $error');
      throw error;
    }
  }

  ///////////////////////////////////////////////////////////////////////////
  Future<List<RegionalRankingModel>> fetchRegionalRankingAll() async {
    final url = Uri.parse('${apiUrlconst}regional-ranking');
    String token = TokenManager().token;

    final headers = {
      'Authorization': 'Bearer $token',
    };
    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        print(response.body);

        final List<dynamic> jsonData = json.decode(response.body);
        print(response.body);

        return jsonData
            .map((data) => RegionalRankingModel.fromJson(data))
            .toList();
      } else {
        print(
            'Failed to fetch regional ranking. Status code: ${response.statusCode}');
        return [];
      }
    } catch (error) {
      print('Error fetching regional ranking: $error');
      throw error;
    }
  }

  //////////////////////// Global Ranking ///////////////////////////
  Future<List<RegionalRankingModel>> fetchGlobalRankingAll() async {
    final url = Uri.parse('${apiUrlconst}global-ranking');
    String token = TokenManager().token;

    final headers = {
      'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        print(response.body);

        final List<dynamic> jsonData = json.decode(response.body);
        print(response.body);

        return jsonData
            .map((data) => RegionalRankingModel.fromJson(data))
            .toList();
      } else {
        print(
            'Failed to fetch global ranking. Status code: ${response.statusCode}');
        return [];
      }
    } catch (error) {
      print('Error fetching global ranking: $error');
      throw error;
    }
  }
}
