import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/bloc_auth/Logout/logout_user_repo.dart';
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';

import '../../widgets/tokenmanager.dart';

class AccountDeletionApiService {
  Future<void> deleteAccountAndLogout(BuildContext context) async {
    final String endpoint = '${apiUrlconst}users/delete-account';
    String token = TokenManager().token;

    try {
      final http.Response response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      // Print the response
      print(
          'Delete Account Response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        // Call logoutUser if the response code is 200
        await LogoutApiService().logoutUser();
        TokenManager().setToken('');
        IdManager().setId('');
        RegionManager().setRegion('');
        CinManager().setCin('');
        updateSwitchValueToFalse();
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => WillPopScope(
              onWillPop: () async {
                return false;
              },
              child: LoginTabbar(),
            ),
          ),
        );

        // Call deleteSwitchValue after successful deletion and logout
      }
    } catch (error) {
      throw Exception('Failed to delete account: $error');
    }
  }

  Future<void> updateSwitchValueToFalse() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('switchValue', false);

    // Print the updated switch value
    print('Updated switch valueeeeeeeeeettttt: false');
  }
}
