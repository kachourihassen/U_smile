import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/pages/quiz/levels/levels.dart';

import '../../../internationalization/translation_controller.dart';

class LevelVisit extends StatefulWidget {
  final GlobalKey? levelsKey; // Declare levelsKey as a parameter
  const LevelVisit({super.key, this.levelsKey});

  @override
  State<LevelVisit> createState() => _LevelVisitState();
}

class _LevelVisitState extends State<LevelVisit> {
  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LevelsPage()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              image: DecorationImage(
                image: AssetImage(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/visit_level_dark.png"
                        : "assets/images/visit_level_light.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 15.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 7),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(() => Text(
                                    _translationController.translations["pages"]
                                            ["dashboard"]['apprends'] ??
                                        "Apprends en t'amusant et développe",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                            fontSize: 13.sp,
                                            fontFamily: "Montserrat"),
                                  )),
                              SizedBox(height: 3.h),
                              Obx(() => RichText(
                                    text: TextSpan(
                                      text:
                                          "${_translationController.translations["pages"]["dashboard"]['ur_talents']} ",
                                      style: TextStyle(
                                          decoration: TextDecoration.none,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Color(0xff9DF6DE)
                                              : Color(0xff7F52FF),
                                          fontSize: 22.sp,
                                          fontFamily: "Montserrat"),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: _translationController
                                                      .translations["pages"]
                                                  ["dashboard"]['hidden'] ??
                                              " cachés",
                                          style: TextStyle(
                                              decoration: TextDecoration.none,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                              fontSize: 13.sp,
                                              fontFamily: "Montserrat"),
                                        ),
                                        TextSpan(
                                          text: " !",
                                          style: TextStyle(
                                              decoration: TextDecoration.none,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff9DF6DE)
                                                  : Color(0xff7F52FF),
                                              fontSize: 22.sp,
                                              fontFamily: "Montserrat"),
                                        )
                                      ],
                                    ),
                                  )),
                              SizedBox(height: 6.h),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => LevelsPage()),
                                  );
                                },
                                child: Obx(() => Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(7.r),
                                          gradient: LinearGradient(
                                              colors: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? [
                                                      Colors.white
                                                          .withOpacity(0.01),
                                                      Colors.white
                                                          .withOpacity(0.08),
                                                    ]
                                                  : [
                                                      Colors.white
                                                          .withOpacity(0.01),
                                                      Color(0xff7F52FF)
                                                          .withOpacity(0.37),
                                                    ],
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter)),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 12.w, vertical: 8.h),
                                        child: FittedBox(
                                          fit: BoxFit.fitWidth,
                                          child: Text(
                                            _translationController
                                                        .translations["pages"]
                                                    ["dashboard"]['start_ad'] ??
                                                "Je démarre l'aventure maintenant",
                                            style: TextStyle(
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: "Montserrat",
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? Color(0xff9DF6DE)
                                                    : Color(0xff7F52FF)),
                                          ),
                                        ),
                                      ),
                                    )),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        "assets/images/dashboard_talent.svg",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 20.h,
        )
      ],
    );
  }
}
