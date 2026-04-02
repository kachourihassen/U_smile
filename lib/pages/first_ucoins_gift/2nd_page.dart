import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/first_ucoins_gift/3rd_page.dart';
import 'package:usmile/widgets/button_widget.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

final TranslationController _translationController = Get.find();

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
          Color(0xff33006F).withOpacity(0.28),
          Color(0xff4900AD).withOpacity(0.28),
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80.h),
            Container(
              width: double.infinity,
              child: Image.asset(
                "assets/images/reward_2nd.png",
                height: 350.h,
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.only(left: 30.w, right: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["celebrer"] ??
                        "Mais pour célébrer",
                    style: TextStyle(
                        fontSize: 24.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["arrivee"] ??
                        "Ton arrivée !!",
                    style: TextStyle(
                        fontSize: 24.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_app_decision"] ??
                        "U-App a décidé ",
                    style: TextStyle(
                        fontSize: 24.sp,
                        color: Color(0xff561FE4),
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_app_exception"] ??
                        "de faire une exception",
                    style: TextStyle(
                        fontSize: 24.sp,
                        color: Color(0xff561FE4),
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_app_gift"] ??
                        "Gagne jusqu'à 15 U-coins ...",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_app_promo"] ??
                        "Même si la promo n'est pas validée",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Center(
              child: Button_swipe(
                title: _translationController.translations["pages"]
                        ["create_profile"]["next_step"] ??
                    "Suivant",
                action: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) => ThirdPage()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
