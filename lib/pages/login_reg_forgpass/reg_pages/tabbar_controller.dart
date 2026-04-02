import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegistrationtabController extends GetxController with GetSingleTickerProviderStateMixin{
  late TabController tabController;
   RxBool isEmailTabSelected = true.obs; // Track the selected tab index

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
     tabController.addListener(() {
      // Update the selected tab index
      isEmailTabSelected.value = tabController.index == 0;
    });
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
   void switchTab(int index) {
    tabController.index = index;
  }
}