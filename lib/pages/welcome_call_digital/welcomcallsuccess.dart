import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
//import 'package:get/get.dart';
import 'package:usmile/core/colors/app_const.dart';
//import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';

import '../../internationalization/translation_controller.dart';

class welcomcallsuccess extends StatefulWidget {
  const welcomcallsuccess({
    super.key,
  });

  @override
  State<welcomcallsuccess> createState() => _welcomcallsuccessState();
}

class _welcomcallsuccessState extends State<welcomcallsuccess> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    //final TranslationController _translationController = Get.find();

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Color(0xff162034)
            : Color(0xffF2F2F2),
        body: SingleChildScrollView(
          child: Stack(children: [
            Padding(
              padding: EdgeInsets.only(
                  top: height * .1, left: width * .075, right: width * .075),
              child: Container(
                width: width * 3.09,
                padding:
                    EdgeInsets.only(left: width * .075, right: width * .075),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(31.r)),
                  color: Theme.of(context).brightness == Brightness.light
                      ? Color(0xffE5E1F0)
                      : Colors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20.h),
                    SvgPicture.asset(
                        Theme.of(context).brightness == Brightness.dark
                            ? "assets/images/wc_dark.svg"
                            : "assets/images/wc_light.svg"),
                    SizedBox(
                      height: 20.h,
                    ),
                    Obx(() => Text(
                          _translationController.translations["pages"]["wcd"]
                                  ['felicitationn'] ??
                              "Félicitation!",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Montserrat",
                            fontSize: 24.sp,
                            color: AppConst.text,
                          ),
                          textAlign: TextAlign.center,
                        )),
                    SizedBox(
                      height: 15.h,
                    ),
                    Obx(() => Text(
                          _translationController.translations["pages"]["wcd"]
                                  ['demand_encoded'] ??
                              "• Votre demande va être encodé dans le système.",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppConst.text,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() => Text(
                          _translationController.translations["pages"]["wcd"]
                                  ['receive_mail'] ??
                              "• Vous allez recevoir un courrier avec votre date d’installation et les tarifs hors promotions.",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppConst.text,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() => Text(
                          _translationController.translations["pages"]["wcd"]
                                  ['apply_promo'] ??
                              "• Pas d’inquiétude la super promo sera bien appliqué sur vos services.",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppConst.text,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() => Text(
                          _translationController.translations["pages"]["wcd"]
                                  ['client_service'] ??
                              "• Un service client personnalisé et bien d’autres choses.",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppConst.text,
                          ),
                        )),
                    SizedBox(
                      height: 80.h,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: height * .74, left: width * .12, right: width * .12),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginTabbar()),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(top: height * .018),
                  child: Center(
                      child: SvgPicture.asset(
                          Theme.of(context).brightness == Brightness.dark
                              ? "assets/images/btn_next_dark.svg"
                              : "assets/images/btn_next_light.svg")),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
