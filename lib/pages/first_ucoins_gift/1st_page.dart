import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/pages/first_ucoins_gift/2nd_page.dart';
import 'package:usmile/widgets/button_widget.dart';

import '../../internationalization/translation_controller.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

final TranslationController _translationController = Get.find();

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/1st_page_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 80.h),
            Container(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(left: 30.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["gift"] ??
                          "Cadeau",
                      style: TextStyle(
                        fontSize: 60.sp,
                        color: Color(0xff561FE4),
                      ),
                    ),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["wlcm"] ??
                          "de bienvenue",
                      style: TextStyle(fontSize: 38.sp, color: Colors.white),
                    ),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["exception"] ??
                          "exceptionnel !!",
                      style: TextStyle(fontSize: 38.sp, color: Colors.white),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["with_uapp"] ??
                          "Avec la U-App :",
                      style: TextStyle(
                          fontSize: 24.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["1st_line"] ??
                          "1. Tu partages une promo exclusive. ",
                      style: TextStyle(fontSize: 17.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["2nd_line"] ??
                          "2. La personne valide ton choix. ",
                      style: TextStyle(fontSize: 17.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      _translationController.translations["pages"]
                              ["first_ucoins_gift"]["3rd_line"] ??
                          "3. Tu gagnes des U-coins.  ",
                      style: TextStyle(fontSize: 17.sp, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 250.h),
            Button_swipe(
              title: _translationController.translations["pages"]
                      ["create_profile"]["next_step"] ??
                  "Suivant",
              action: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) => SecondPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
