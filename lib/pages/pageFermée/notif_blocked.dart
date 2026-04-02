import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class LevelsConstruc extends StatelessWidget {
  final TranslationController _translationController = Get.find();
  LevelsConstruc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
              _translationController.translations["pages"]["dashboard"]
                  ["notifications"],
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 16.sp,
                  ),
            )),
        centerTitle: true,
        elevation: 0,
        backgroundColor:
            Theme.of(context).colorScheme.background.withOpacity(1),
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Padding(
            padding: EdgeInsets.only(left: 7.w),
            child: SvgPicture.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? "assets/images/backbtn_dark.svg" 
                  : "assets/images/backbtn.svg",
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset('assets/images/construc.json'),
                Text(
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 30.sp,
                        ),
                    textAlign: TextAlign.center,
                    "${_translationController.translations["pages"]["dashboard"]["in_construction"]}")
              ],
            ),
          ),
        ],
      ),
    );
  }
}
