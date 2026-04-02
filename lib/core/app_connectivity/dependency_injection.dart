import 'package:get/get.dart';
import 'package:usmile/core/app_connectivity/connectivity_controller.dart';

class DependencyInjection {
  static void init() {
    Get.put<NetworkController>(NetworkController(), permanent: true);
  }
}
