import 'package:get/get.dart';

class Countries {
  final String name;
  final String flagUrl;
  final String countryCode;

  Countries({
    required this.name,
    required this.flagUrl,
    required this.countryCode,
  });
}

List<Countries> countries = [
  Countries(
      name: 'Belgium',
      flagUrl: 'assets/images/belgium_flag.svg',
      countryCode: "+32"),
  Countries(
      name: 'France',
      flagUrl: 'assets/images/france_flag.svg',
      countryCode: "+33"),
];

class CustomPhoneController extends GetxController {
  final selectedCountry = countries[0].obs; // Initialize with the first country

  void updateSelectedCountry(Countries country) {
    selectedCountry.value = country;
  }

  String getPrefix() {
    // Return the prefix based on the selected country
    switch (selectedCountry.value.name) {
      case 'Belgium':
        return '0032';
      case 'France':
        return '0033';
      default:
        return ''; // Default empty string
    }
  }

  int getMaxDigitLength() {
    switch (selectedCountry.value.name) {
      case 'Belgium':
        return 10;
      case 'France':
        return 9;
      default:
        return 0;
    }
  }
}
