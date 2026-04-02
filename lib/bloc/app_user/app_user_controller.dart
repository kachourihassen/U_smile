// ignore_for_file: unnecessary_null_comparison

import 'package:get/get.dart';
import 'package:usmile/bloc/app_user/app_user_repo.dart';
import 'package:usmile/models/Appuser_model.dart';

class GetAppuserController extends GetxController { 
  bool get hasMoreAppuser => currentPage.value < lastPage.value;
  final _apiService = AppuserApiService();
  final isLoading = true.obs;
  final page = 1.obs;
  final currentPage = 1.obs;
  final lastPage = 1.obs;
  final initialAppuser = <Datum>[].obs;
  final additionalAppuser = <Datum>[].obs;
  List<Datum> get appusers => [...initialAppuser, ...additionalAppuser];

  @override
  void onReady() {
    super.onReady();
    fetchInitialAppuser();
  }

  @override
  void onInit() {
    super.onInit();
    fetchInitialAppuser();
    ();
  }

  Future<void> fetchInitialAppuser() async {
    try {
      isLoading.value = true;

      final result = await _apiService.fetchAppuser(page.value);

      additionalAppuser.clear();
      initialAppuser.assignAll(result.data ?? []);

      currentPage.value = result.currentPage ?? 1;
      lastPage.value = result.lastPage ?? 1;
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAdditionalAppuser() async {
    try {
      isLoading.value = true;

      if (hasMoreAppuser) {
        final nextPage = currentPage.value + 1;
        final result = await _apiService.fetchAppuser(nextPage);
        additionalAppuser.addAll(result.data ?? []);
        currentPage.value = result.currentPage ?? 1;
        lastPage.value = result.lastPage ?? 1;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

 

  void resetPagination() {
    additionalAppuser.clear();
    page.value = 1;
    currentPage.value = 1;
    lastPage.value = 1;
  }

  @override
  void onClose() {
    super.onClose();
    resetPagination();
  }
}
