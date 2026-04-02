import 'dart:async';

import 'package:get/get.dart';
import 'package:usmile/bloc/welcome_call/client_data_repo.dart';
import 'package:usmile/models/client_data_model.dart';

class ClientDataController extends GetxController {
  final ClientDataApiService _clientDataApiService = ClientDataApiService();
  final Rx<ClientData?> clientData = Rx<ClientData?>(null);
  final Rxn<String> codePostal = Rxn<String>();

  @override
  void onInit() {
    super.onInit();

    fetchClientData();
  }

  Future<void> fetchClientData() async {
    try {
      clientData.value = await _clientDataApiService.fetchClientData();
    } catch (error) {
      print('Error fetching client data: $error');
    }
  }

  // Function to retrieve localite and code postal by ID
  Map<String, String> getLocaliteAndCodePostalById(int id) {
    Map<String, String> result = {'localite': '', 'codePostal': ''};

    // Check if clientData is available
    if (clientData.value != null) {
      // Iterate through codesPostaux to find matching ID
      for (var code in clientData.value!.codesPostaux) {
        if (code.id == id) {
          result['localite'] = code.localite;
          result['codePostal'] = code.codePostal;
          break;
        }
      }
    }

    return result;
  }

  // Function to retrieve localite and code postal by ID
  Map<String, String> getFormesJuridiquesbyID(int id) {
    Map<String, String> result = {'nom': '', 'affichage': ''};

    // Check if clientData is available
    if (clientData.value != null) {
      // Iterate through codesPostaux to find matching ID
      for (var idFormeJuridique in clientData.value!.formesJuridiques) {
        if (idFormeJuridique.id == id) {
          result['nom'] = idFormeJuridique.nom;
          result['affichage'] = idFormeJuridique.affichage;
          break;
        }
      }
    }

    return result;
  }

  List<String> getLocalitesByCodePostal(String codePostal) {
    List<String> localites = [];

    if (clientData.value != null) {
      for (var code in clientData.value!.codesPostaux) {
        if (code.codePostal == codePostal) {
          localites.add(code.localite);
        }
      }
    }

    return localites;
  }
  List<FormesJuridiques> getFormesJuridiquesList() {
  if (clientData.value != null) {
    return clientData.value!.formesJuridiques;
  } else {
    return [];
  }
}

}
