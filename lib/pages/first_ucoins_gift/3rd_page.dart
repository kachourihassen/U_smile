import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/first_ucoins_gift/parrinage_ios_4.dart';
import 'package:usmile/widgets/button_widget.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

final TranslationController _translationController = Get.find();

class _ThirdPageState extends State<ThirdPage> {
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
            Padding(
              padding: EdgeInsets.only(left: 30.w, right: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["how"] ??
                        "Comment",
                    style: TextStyle(
                        fontSize: 45.sp,
                        color: Color(0xff561FE4),
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["it_works"] ??
                        "ça marche ??",
                    style: TextStyle(
                        fontSize: 40.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["send_link"] ??
                        "1. Envoie le lien ci-dessous à trois Personnes de ton entourage",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["select_promo"] ??
                        "2. La personne sélectionne Une promotion",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_coins_offer"] ??
                        "3. U-app t’offre immédiatement 5 U-coins",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 260.h),
            Center(
              child: Button_swipe(
                title: _translationController.translations["pages"]
                        ["first_ucoins_gift"]["get_link"] ??
                    "J'accède a mon lien",
                action: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) =>
                              Parrinage_ios_4()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
