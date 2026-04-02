import 'dart:convert';
import 'package:get/get.dart';
import 'package:usmile/bloc/constant.dart';
import 'package:http/http.dart' as http;

class ContractService extends GetConnect {
  Future<dynamic> getContractServices(String code, String contractType) async {
    final url = '${apiUrlconst}u-care/clients/get-contract-services';
    final headers = {
      'Content-Type': 'application/json',
    };
    Map<String, String> payload = {
      'code': code,
      'contract_type': contractType,
    };

    final response = await post(url, jsonEncode(payload), headers: headers);

    if (response.statusCode == 200) {
      //print(" get contract services ${response.body}");
      return response.body;
    } else {
      return 'Failed to get contract services';
    }
  }
  /////////////////////////////////////////////////////////////////////////////////

  Future<bool> updateUserData({
    required String code,
    required String contractType,
    required String cinRecto,
    required String cinVerso,
    required String selfie,
    required String nom,
    required String prenom,
    required int idCivilite,
    required String dateNaissance,
    required String numeroContact,
    required String adresseEmail,
    String? numeroCarteIdentite,
    int? typeClient,
    String? nomSociete,
    String? numeroTva,
    int? idFormeJuridique,
    required String langue,
    String? iban,
    String? bic,
    required String adresseClient,
    required String adresseClientNumero,
    String? adresseClientBoite,
    String? adresseClientEtage,
    required int idAdresseClientCodePostal,
    String? adresseInstallation,
    String? adresseInstallationNumero,
    String? adresseInstallationBoite,
    String? adresseInstallationEtage,
    int? idAdresseInstallationCodePostal,
    String? adresseFacturation,
    String? adresseFacturationNumero,
    String? adresseFacturationBoite,
    String? adresseFacturationEtage,
    int? idAdresseFacturationCodePostal,
  }) async {
    final url = '${apiUrlconst}u-care/clients/update-digital-welcome-call';
    final headers = {'Content-Type': 'application/json'};
    final body = {
      'code': code,
      'contract_type': contractType,
      'cin_recto': cinRecto,
      'cin_verso': cinVerso,
      'selfie': selfie,
      'nom': nom,
      'prenom': prenom,
      'id_civilite': idCivilite,
      'date_naissance': dateNaissance,
      'numero_contact': numeroContact,
      'adresse_email': adresseEmail,
      'numero_carte_identite': numeroCarteIdentite,
      'type_client': typeClient,
      'nom_societe': nomSociete,
      'numero_tva': numeroTva,
      'id_forme_juridique': idFormeJuridique,
      'langue': langue,
      'iban': iban,
      'bic': bic,
      'adresse_client': adresseClient,
      'adresse_client_numero': adresseClientNumero,
      'adresse_client_boite': adresseClientBoite,
      'adresse_client_etage': adresseClientEtage,
      'id_adresse_client_code_postal': idAdresseClientCodePostal,
      'adresse_installation': adresseInstallation,
      'adresse_installation_numero': adresseInstallationNumero,
      'adresse_installation_boite': adresseInstallationBoite,
      'adresse_installation_etage': adresseInstallationEtage,
      'id_adresse_installation_code_postal': idAdresseInstallationCodePostal,
      'adresse_facturation': adresseFacturation,
      'adresse_facturation_numero': adresseFacturationNumero,
      'adresse_facturation_boite': adresseFacturationBoite,
      'adresse_facturation_etage': adresseFacturationEtage,
      'id_adresse_facturation_code_postal': idAdresseFacturationCodePostal,
    };

    try {
      final response = await http.patch(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        print('Data updated successfully');
        return true;
      } else {
        print('Failed to update data: ${response.body}');
        return false;
      }
    } catch (error) {
      print('Error: $error');
      return false;
    }
  }

  ///////////////////////////////////////////////////////////////////////
  Future<bool> requestWelcomeCall({
    required String code,
    required String contractType,
    required bool? condition,
  }) async {
    final url = '${apiUrlconst}u-care/clients/approve-welcome-call';
    final headers = {'Content-Type': 'application/json'};
    Map<String, dynamic> payload = {
      'code': code,
      'contract_type': contractType,
      'request_phone_welcome_call': condition,
    };

    try {
      final response = await post(url, jsonEncode(payload), headers: headers);

      if (response.statusCode == 200) {
        print('Welcome call requested successfully');
        return true;
      } else {
        print('Failed to request welcome call: ${response.body}');
        return false;
      }
    } catch (error) {
      print('Error: $error');
      return false;
    }
  }
}
