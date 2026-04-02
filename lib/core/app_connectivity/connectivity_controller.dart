import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class NetworkController extends GetxController {
  final TranslationController _translationController =
      Get.put(TranslationController());
  final Connectivity _connectivity = Connectivity();
  bool _isDialogOpen = false;

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  void _updateConnectionStatus(ConnectivityResult connectivityResult) {
    if (connectivityResult == ConnectivityResult.none) {
      _showNoInternetDialog();
    } else {
      if (_isDialogOpen) {
        Get.back();
        _isDialogOpen = false;
      }
    }
  }

  void _showNoInternetDialog() {
    _callDialog(Get.context!);
  }

  void _callDialog(BuildContext context) {
    if (!_isDialogOpen) {
      Get.dialog(
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: AlertDialog(
            title: Lottie.asset("assets/images/network.json",
                height: 100.h, width: 100.w),
            content: Obx(() => Text(
                  _translationController.translations["error"]["error_modal"]
                      ["error_connection"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 16.sp,
                      ),
                )),
            backgroundColor: Theme.of(context).colorScheme.background,
            elevation: 24.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
        barrierDismissible: false,
      );
      _isDialogOpen = true;
    }
  }
}
