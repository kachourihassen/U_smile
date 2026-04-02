import 'package:get/get.dart';
import 'package:usmile/bloc/ucare/contracts_list/contracts_list_repo.dart';
import 'package:usmile/models/contracts_list_model.dart';

class GetContractsController extends GetxController {
  var contractsList = <ContractsList>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchContracts();
  }

  void fetchContracts() async {
    try {
      isLoading(true);
      final apiService = GetContractsApiService();
      contractsList(await apiService.getContracts());
    } catch (error) {
      // Print the specific error message
      print('Error fetching contracts: $error');
    } finally {
      isLoading(false);
    }
  }
}
