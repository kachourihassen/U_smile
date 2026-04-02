import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/welcome_call_digital/verif_code.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/language_bottom_sheet.dart';

class Contract_Type extends StatefulWidget {
  const Contract_Type({super.key});

  @override
  State<Contract_Type> createState() => _Contract_TypeState();
}

final TranslationController _translationController =
    Get.put(TranslationController());

class _Contract_TypeState extends State<Contract_Type> {
  bool isChecked = false;

  String? typecontract = "";
  List<bool> isSelectedList = List.generate(2, (index) => false);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          leading: Padding(
            padding: EdgeInsets.all(17),
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25.0),
                    ),
                  ),
                  context: context,
                  builder: (BuildContext context) {
                    return LanguageBottomSheet(
                      onTapEn: () {
                        _translationController.changeLanguage('en');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                      onTapFr: () {
                        _translationController.changeLanguage('fr');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                      onTapNl: () {
                        _translationController.changeLanguage('nl');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                    );
                  },
                );
              },
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.light
                    ? "assets/images/globe_white.svg"
                    : "assets/images/globe_dark.svg",
                height: 10.h,
                width: 10.w,
              ),
            ),
          ),
          automaticallyImplyLeading: false,
          title: CheckboxButton(),
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          actions: [
            Icon(
              AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark
                  ? CupertinoIcons.moon
                  : CupertinoIcons.sun_min,
              color: Colors.orange,
            ),
            Transform.scale(
              scale: 0.7,
              child: CupertinoSwitch(
                activeColor: Colors.orange,
                value: AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark,
                onChanged: (value) {
                  if (value) {
                    AdaptiveTheme.of(context).setDark();
                  } else {
                    AdaptiveTheme.of(context).setLight();
                  }
                },
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Align(
              alignment: Alignment.bottomLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginTabbar()),
                  );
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
            SizedBox(
              height: 50.w,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28.r),
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Color(0xff0E0867).withOpacity(0.27)
                      : Color(0xffDCD5F4).withOpacity(0.5),
                ),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 21.w, vertical: 25.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          "assets/images/thumb.png",
                          height: 93.h,
                          width: 100.w,
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Obx(() => Text(
                            _translationController.translations["pages"]["wcd"]
                                ["bravo"],
                            style: TextStyle(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : Color(0xff0E0867),
                                fontSize: 21.sp,
                                fontWeight: FontWeight.bold),
                          )),
                      Obx(() => Text(
                            _translationController.translations["pages"]["wcd"]
                                    ["new_demand"] ??
                                "Pour votre nouvelle demande.",
                            style: TextStyle(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Color(0xff0E0867),
                              fontSize: 16.sp,
                            ),
                          )),
                      SizedBox(
                        height: 10.h,
                      ),
                      Obx(() => Text(
                            _translationController.translations["pages"]["wcd"]
                                    ["wlcm_onboard"] ??
                                "Bienvenue à bord!",
                            style: TextStyle(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : Color(0xff0E0867),
                                fontSize: 21.sp,
                                fontWeight: FontWeight.bold),
                          )),
                      Obx(() => Text(
                            _translationController.translations["pages"]["wcd"]
                                    ["demand_validation"] ??
                                "Nous allons valider votre demande et vous fournir les informations nécessaires pour l'activation ou l'installation de vos services.",
                            style: TextStyle(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Color(0xff0E0867),
                              fontSize: 16.sp,
                            ),
                          )),
                    ],
                  ),
                ),
              ),
            ),
            // SvgPicture.asset(
            //   Theme.of(context).brightness == Brightness.dark
            //       ? "assets/images/contract_type_dark.svg"
            //       : "assets/images/contract_type.svg",
            // ),
            // SizedBox(
            //   height: 25.h,
            // ),
            // Obx(() => Text(
            //       // 'Type de contrat',
            //       _translationController.translations["pages"]["login"]
            //           ["contract type"],
            //       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            //             fontSize: 21.sp,
            //             fontWeight: FontWeight.w600,
            //           ),
            //       textAlign: TextAlign.center,
            //     )),
            SizedBox(
              height: 30.h,
            ),
            Container(
              height: 245.h,
              padding: EdgeInsets.only(left: 15, right: 15),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: 2,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        isSelectedList = List.generate(2, (i) => i == index);
                        index == 0
                            ? typecontract = "proximus"
                            : typecontract = "mega";
                      });
                    },
                    child: Card(
                      elevation: 0,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFFEFEAFF)
                          : Color(0xffDCD5F4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 5.h),
                              child: Image.asset(
                                index == 0
                                    ? "assets/images/proximus_logo.png"
                                    : "assets/images/mega_logo.png",
                                height: 115.h,
                                width: 115.w,
                              ),
                            ),
                          ),
                          if (isSelectedList[index])
                            Positioned(
                              top: 10.0,
                              right: 10.0,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Color(0xff131942)
                                      : Color(0xFF7F52FF),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Icon(
                                    Icons.check,
                                    size: 15,
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Obx(
              () => Button_swipe(
                title: _translationController.translations["pages"]
                    ["create_profile"]["confirm"],
                action: () {
                  if (typecontract != "") {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              Verif_code_welcome(typecontract: typecontract!)),
                    );
                  }
                },
              ),
            ),
            SizedBox(
              height: 30.w,
            ),
          ],
        )),
      ),
    );
  }
}
