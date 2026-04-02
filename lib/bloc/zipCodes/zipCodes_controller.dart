import 'package:get/get.dart';
import 'package:usmile/bloc/zipCodes/zipCode_api_service.dart';
import 'package:usmile/bloc/zipCodes/zipCodes_model.dart';

class ZipCodesController extends GetxController {
  // Observable list to store the fetched zip codes
  var zipCodes = <ZipCodes>[].obs;

  // Create an instance of the ZipCodesApiService
  final ZipCodesApiService _zipCodesApiService = ZipCodesApiService();

  // RxList to store the selected zip code results
  var selectedZipCodes = RxList<ZipCodes>([]);

  @override
  void onInit() {
    super.onInit();
    // Automatically fetch the zip codes when the controller is initialized
    fetchZipCodes();
  }

  // Method to fetch the zip codes
  void fetchZipCodes() async {
    try {
      // Call the API to get the zip codes
      final List<ZipCodes> response = await _zipCodesApiService.fetchZipCodes();
      // Update the observable list with the fetched data
      zipCodes.assignAll(response);
    } catch (e) {
      // Handle any errors that occur during the API call
      print('Error fetching zip codes: $e');
    }
  }

  void fetchZipCodeDetails(String zipCode) {
    // Find all the zip code details from the list that match the entered zip code
    final matchingZipCodes = zipCodes
        .where(
          (zipCodeData) => zipCodeData.zipCode?.toString() == zipCode,
        )
        .toList();

    // Update the selectedZipCodes list
    selectedZipCodes.assignAll(matchingZipCodes);
  }
}
