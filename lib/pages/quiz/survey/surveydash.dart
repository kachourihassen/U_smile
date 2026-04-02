import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_quiz/repo_survey.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/survey.dart';

class surveydash extends StatefulWidget {
  final int index;
  final int survey;
  final int? quesid;
  surveydash({
    super.key,
    required this.index,
    required this.survey,
    required this.quesid,
  });

  @override
  State<surveydash> createState() => _surveydashState();
}

class _surveydashState extends State<surveydash> {
  final SurveyRepository surveyController = Get.put(SurveyRepository());
  late int currentLocal = 1;
  @override
  void initState() {
    super.initState();
    data();
    _loadCurrentLocal();
  }

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  data() async {
    await Get.put(SurveyRepository());
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Theme.of(context).brightness == Brightness.dark
              ? Color(0xff162034)
              : Color(0xff9F7FFF),
          leading: GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Quetes(
                            index1: widget.index,
                          )),
                );
              });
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
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Color(0xff162034)
            : Color(0xff9F7FFF),
        body: FutureBuilder(
          future: surveyController.fetchSurvey(widget.survey),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                  size: 35,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(child: Lottie.asset('assets/images/emptybox.json'));
            } else if (surveyController.survey.isEmpty) {
              return Center(child: Lottie.asset('assets/images/emptybox.json'));
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? "assets/images/questi_dark.svg"
                          : "assets/images/questi_light.svg",
                      height: 350.h,
                      width: 395.w,
                    ),
                    Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: width * .075, right: width * .075),
                          child: Container(
                            width: width * 1.09,
                            height: height * .35,
                            padding: EdgeInsets.only(
                                left: width * .075, right: width * .075),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(31.r)),
                              color: Color(0xffFFFFFF),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${surveyController.survey[0].translation!.data!.name![currentLocal].value}",
                                  style: TextStyle(
                                    fontFamily: "Montserrat",
                                    fontSize: 26.sp,
                                    color: Color(0xff280A82),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(
                                  height: height * .01,
                                ),
                                Text(
                                  "${surveyController.survey[0].translation!.data!.description![currentLocal].value}",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Color(0xffA7A7A7),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(
                                  height: height * .12,
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SurveyWidget(
                                    index: widget.index,
                                    SurveyWidgets: widget.survey,
                                    quesid: widget.quesid,
                                    surveyName: surveyController
                                        .survey[0]
                                        .translation!
                                        .data!
                                        .name![currentLocal]
                                        .value),
                              ),
                            );
                          },
                          child: Padding(
                            padding: EdgeInsets.only(top: height * .18),
                            child: Center(
                                child: SvgPicture.asset(Theme.of(context)
                                            .brightness ==
                                        Brightness.dark
                                    ? "assets/images/buttonsurvey.svg"
                                    : "assets/images/buttonsurvey_light.svg")),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
