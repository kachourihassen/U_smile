import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/first_ucoins_gift/5th_page.dart';
import 'package:usmile/widgets/button_widget.dart';

class FourthPage extends StatefulWidget {
  const FourthPage({super.key});

  @override
  State<FourthPage> createState() => _FourthPageState();
}

final TranslationController _translationController = Get.find();

class _FourthPageState extends State<FourthPage> {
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
                  SizedBox(height: 10.h),
                  RichText(
                    text: TextSpan(
                      text: _translationController.translations["pages"]
                              ["first_ucoins_gift"]["promo_validee"] ??
                          "Une promo que t’as partagées est valide , Tu reçois jusqu’a  ",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 17.sp,
                          color: Colors.white),
                      children: [
                        TextSpan(
                          text: ' 200 U-Coins !',
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 19.sp,
                              color: Color(0xffE0AFFF),
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["promo_invalidee"] ??
                        "Aucune de tes promos n’est validée ?",
                    style: TextStyle(fontSize: 17.sp, color: Colors.white),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["promo_invalidee_1"] ??
                        "Ne sois pas triste !",
                    style: TextStyle(
                        fontSize: 20.sp,
                        color: Color(0xffE0AFFF),
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10.h),
                  RichText(
                    text: TextSpan(
                      text: _translationController.translations["pages"]
                              ["first_ucoins_gift"]["welcom_gift"] ??
                          "Pour te souhaiter le bienvenue , on te verse jusqu'à",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 17.sp,
                          color: Colors.white),
                      children: [
                        TextSpan(
                          text: ' 15 U-Coins !',
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 19.sp,
                              color: Color(0xffE0AFFF),
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    child: Image.asset(
                      "assets/images/reward_4th.png",
                      height: 210.h,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(
                              color: Color(0xffE3E3E3).withOpacity(0.83),
                              width: 5),
                          color: Colors.transparent),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 10.h),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset("assets/images/hints.svg"),
                                SizedBox(width: 10.w),
                                Text(
                                  _translationController.translations["pages"]
                                          ["first_ucoins_gift"]["reminder"] ??
                                      "Rappel: 1 U-Coin = 1 Euro",
                                  style: TextStyle(
                                      fontSize: 15.sp,
                                      color: Color(0xffE0AFFF),
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["exchange"] ??
                                  "Echange le directement dans to app Contre des produits, des services,Des bons cadeaux, ou transforme-Les en cash à déposer directement Sur ton compte",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50.h),
            Center(
              child: Button_swipe(
                title: _translationController.translations["pages"]
                        ["first_ucoins_gift"]["get_link_1"] ??
                    "Je récupère mon lien",
                action: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) => FifthPage()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
