import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_rates/repo_rates.dart';
import 'package:usmile/models/rate_model.dart';

  // Import your CurrencyExchangeHistoryApiService

class CurrencyExchangeHistoryController extends GetxController {
  final currencyExchangeHistory =
      RxMap<String, List<CurrencyExchangeHistoryModel>>({});
  final selectedDate = RxString('');

  @override
  void onReady() {
    super.onReady();
    fetchCurrencyExchangeHistory();
  }

  @override
  void onInit() {
    super.onInit();
    fetchCurrencyExchangeHistory();
  }

  Future<void> fetchCurrencyExchangeHistory() async {
    try {
      final apiService = CurrencyExchangeHistoryApiService();
      final response = await apiService.getCurrencyExchangeHistor();

      final Map<String, dynamic> responseData = response;
      final Map<String, List<CurrencyExchangeHistoryModel>> historyMap = {};

      responseData.forEach((date, dataList) {
        if (dataList is List) {
          final historyList = dataList
              .map((data) => CurrencyExchangeHistoryModel.fromJson(data))
              .toList();
          historyMap[date] = historyList;
        }
      });

      currencyExchangeHistory.assignAll(historyMap);

      if (historyMap.isNotEmpty) {
        selectedDate.value = historyMap.keys.first;
      }
    } catch (error) {
      print('Error fetching currency exchange history: $error');
    }
  }
}
