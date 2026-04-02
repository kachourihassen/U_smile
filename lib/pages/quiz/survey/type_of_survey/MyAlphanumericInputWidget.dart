// ignore_for_file: unnecessary_type_check

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/survey.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:usmile/pages/quiz/survey/surveysuccessqualification.dart';
import 'package:usmile/widgets/button_widget.dart';

class MyAlphanumericInputWidget extends StatefulWidget {
  final int index;
  final Slides predefinedAnswers;
  final int? surveyWidgets;
  final String? surveyName;
  const MyAlphanumericInputWidget(
      {super.key,
      required this.index,
      required this.predefinedAnswers,
      required this.surveyWidgets,
      this.surveyName});

  @override
  _MyAlphanumericInputWidgetState createState() =>
      _MyAlphanumericInputWidgetState();
}

class _MyAlphanumericInputWidgetState extends State<MyAlphanumericInputWidget> {
  TextEditingController _alphanumericController = TextEditingController();
  // static final validCharacters = RegExp(r'^[a-zA-Z0-9]+$');
  final alphanumeric = GlobalKey<FormState>();
  final TranslationController _translationController = Get.find();

  late int currentLocal = 1;

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _alphanumericController = TextEditingController();
    _loadCurrentLocal();
  }

  @override
  void dispose() {
    _alphanumericController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return new WillPopScope(
      onWillPop: () async => false,
      child: Material(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: alphanumeric,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 25.h),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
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
                  SizedBox(height: 20.h),
                  CustomTextform(
                    placeholder: _translationController.translations["pages"]
                            ["dashboard"]['answer_alphanumeric'] ??
                        "reponse alphanumerique",
                    controller: _alphanumericController,
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                  ),
                  SizedBox(height: 60.h),
                  Button_swipe(
                      title: _translationController.translations["pages"]
                          ["exchange"]['next_step'],
                      action: () {
                        final input = _alphanumericController.text;
                        if (input.isEmpty) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                  failureMessage: _translationController
                                                  .translations["pages"]
                                              ["dashboard"]
                                          ['alphanumeric_dialog'] ??
                                      "la réponse doit etre alphanumerique");
                            },
                          );
                        } else if (!input.contains(RegExp(r'^[a-zA-Z0-9]+$'))) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                  failureMessage: _translationController
                                                  .translations["pages"]
                                              ["dashboard"]
                                          ['alphanumeric_dialog'] ??
                                      "la réponse doit etre alphanumerique");
                            },
                          );
                        } else {
                          print(
                              "object ${widget.predefinedAnswers.slide!.id!}");
                          ApiRepositoryQuiz()
                              .createSlideResponse(
                            slideId: widget.predefinedAnswers.slide!.id!,
                            responses: input,
                            action: 'next',
                          )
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
                                Map<String, dynamic> survey = data["survey"];

                                int surveyId = survey["id"];
                                Navigator.pushReplacement(
                                  context,
                                  isid.runtimeType == int
                                      ? MaterialPageRoute(
                                          builder: (context) => SurveyWidget(
                                              index: widget.index,
                                              SurveyWidgets:
                                                  widget.surveyWidgets,
                                              quesid: surveyId,
                                              surveyName: widget.surveyName),
                                        )
                                      : MaterialPageRoute(
                                          builder: (context) => surveysuccess(
                                              index: widget.index),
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
        ),
      ),
    );
  }
}
