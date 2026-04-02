// ignore_for_file: unnecessary_type_check

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/survey.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:usmile/pages/quiz/survey/surveysuccessqualification.dart';
import 'package:usmile/widgets/button_widget.dart';

class MyGridViewMultiple extends StatefulWidget {
  final int index;
  final Slides predefinedAnswers;
  final int? surveyWidgets;
  final String? surveyName;
  MyGridViewMultiple(
      {Key? key,
      required this.index,
      required this.predefinedAnswers,
      required this.surveyWidgets,
      this.surveyName})
      : super(key: key);

  @override
  _MyGridViewMultipleState createState() => _MyGridViewMultipleState();
}

class _MyGridViewMultipleState extends State<MyGridViewMultiple> {
  late int currentLocal = 1;

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _loadCurrentLocal();
  }

  Set<int> selectedCardIndices = Set();
  Set<int> selectedCardIndicesdata = Set();
  final TranslationController _translationController = Get.find();

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return new WillPopScope(
      onWillPop: () async => false,
      child: Material(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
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
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? "assets/images/backbtn_dark.svg" // SVG path for dark mode
                          : "assets/images/backbtn.svg", // SVG path for non-dark mode
                    ),
                  ),
                ),
              ),
              SizedBox(height: 45.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      width: 2,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white.withOpacity(0.48)
                          : const Color(0xFF7F52FF).withOpacity(0.48),
                    )),
                child: Center(
                    child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: Text(
                    widget.surveyName.toString(),
                    style: TextStyle(
                      fontSize: 19.sp,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : const Color(0xFF0E0867),
                    ),
                  ),
                )),
              ),
              SizedBox(height: 50.h),
              Text(
                "${widget.predefinedAnswers.slide!.translation!.data!.name![currentLocal].value}",
                style: TextStyle(
                  fontSize: 19.sp,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF0E0867),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 50.h),
              Text(
                "${widget.predefinedAnswers.slide!.translation!.data!.name![currentLocal].value}",
                style: TextStyle(
                  fontSize: 19.sp,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF0E0867),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 50.h),
              GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                ),
                itemCount:
                    widget.predefinedAnswers.slide!.predefinedAnswers!.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedCardIndices.contains(index)) {
                          selectedCardIndices.remove(index);
                          selectedCardIndicesdata.remove(widget
                              .predefinedAnswers
                              .slide!
                              .predefinedAnswers![index]
                              .id);
                        } else {
                          selectedCardIndices.add(index);
                          selectedCardIndicesdata.add(widget.predefinedAnswers
                              .slide!.predefinedAnswers![index].id!);
                        }
                      });
                    },
                    child: Card(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF0E0867).withOpacity(0.27)
                          : Color(0xffDBD4F0).withOpacity(0.17),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Color(0xff7F52FF)
                              : Color(0xff7F52FF),
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Image.network(
                                widget
                                            .predefinedAnswers
                                            .slide!
                                            .predefinedAnswers![index]
                                            .file!
                                            .path !=
                                        null
                                    ? "${widget.predefinedAnswers.slide!.predefinedAnswers![index].file!.path}"
                                    : "https://cdn.icon-icons.com/icons2/1378/PNG/512/avatardefault_92824.png",
                                width: 100.0,
                                height: 100.0,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          if (selectedCardIndices.contains(index))
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.white
                                      : Color(0xFF7F52FF),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Icon(
                                    Icons.check,
                                    size: 15,
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Color(0xff511CE3)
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
              SizedBox(height: 60.h),
              Button_swipe(
                  title: _translationController.translations["pages"]
                      ["exchange"]['next_step'],
                  action: () {
                    if (selectedCardIndicesdata.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return FailureDialog(
                              failureMessage: "selectionner au moins une carte"
                              //!!TODO
                              // translationController.translations["pages"]
                              //     ["referral"]['select_product'],
                              // "Veuillez séléctionner au moins un partenaire",
                              );
                        },
                      );
                    } else {
                      print("object ${widget.predefinedAnswers.slide!.id!}");
                      ApiRepositoryQuiz()
                          .createSlideResponseList(
                              slideId: widget.predefinedAnswers.slide!.id!,
                              responses: selectedCardIndicesdata.toList(),
                              action: 'next')
                          .then((value) {
                        var value1 = value.replaceAll('"', '');

                        if (value1 == "finished") {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  surveysuccess(index: widget.index),
                            ),
                          );
                        } else {
                          if (json.decode(value) is Map<String, dynamic>) {
                            Map<String, dynamic> data = json.decode(value);
                            var isid = data["id"];
                            print("id is here ${value}");
                            Map<String, dynamic> survey = data["survey"];

                            int surveyId = survey["id"];
                            print("id is here ${surveyId}");
                            Navigator.pushReplacement(
                              context,
                              isid.runtimeType == int
                                  ? MaterialPageRoute(
                                      builder: (context) => SurveyWidget(
                                          index: widget.index,
                                          SurveyWidgets: widget.surveyWidgets,
                                          quesid: surveyId,
                                          surveyName: widget.surveyName),
                                    )
                                  : MaterialPageRoute(
                                      builder: (context) =>
                                          surveysuccess(index: widget.index),
                                    ),
                            );
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    surveysuccessQualification(
                                        index: widget.index,
                                        qualification: value1),
                              ),
                            );
                          }
                        }
                      });
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
