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
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/survey.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:usmile/pages/quiz/survey/surveysuccessqualification.dart';
import 'package:usmile/widgets/button_widget.dart';

class MyTextAreaInputWidget extends StatefulWidget {
  final int index;
  final Slides predefinedAnswers;
  final int? surveyWidgets;
  final String? surveyName;
  const MyTextAreaInputWidget(
      {super.key,
      required this.index,
      required this.predefinedAnswers,
      required this.surveyWidgets,
      this.surveyName});
  @override
  _MyTextAreaInputWidgetState createState() => _MyTextAreaInputWidgetState();
}

class _MyTextAreaInputWidgetState extends State<MyTextAreaInputWidget> {
  TextEditingController _textController = TextEditingController();
  final TranslationController _translationController = Get.find();
  late int currentLocal = 1;
  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _loadCurrentLocal();
  }

  @override
  void dispose() {
    _textController.dispose();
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
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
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
                DescirptionField(controller: _textController),
                SizedBox(height: 60.h),
                Button_swipe(
                    title: _translationController.translations["pages"]
                        ["exchange"]['next_step'],
                    action: () {
                      final input = _textController.text;
                      if (input.isEmpty) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                                failureMessage:
                                    _translationController.translations["pages"]
                                            ["dashboard"]['answer'] ??
                                        "Veuillez répondre à la question");
                          },
                        );
                      } else {
                        // Continue with the API call logic
                        print("object ${widget.predefinedAnswers.slide!.id!}");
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
      ),
    );
  }
}

class DescirptionField extends StatelessWidget {
  final TextEditingController? controller;
  final bool isTablet;

  const DescirptionField({
    super.key,
    this.controller,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    return TextFormField(
      maxLines: 10,
      cursorColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.white
          : AppConst.text,
      style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
          fontSize: 13.sp),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return _translationController.translations["pages"]["dashboard"]
              ["description_req"];
        }
        if (value.length < 10) {
          return _translationController.translations["pages"]["dashboard"]
              ["description_min_length"];
        }
        return null;
      },
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        errorStyle: TextStyle(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.red
              : Colors.orange,
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.red
                : Colors.orange,
          ),
          borderRadius: BorderRadius.circular(31.0),
        ),
        errorMaxLines: 2,
        prefixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 18.h,
          minWidth: isTablet ? 29.w : 20.w,
        ),
        hintText: _translationController.translations["pages"]["dashboard"]
                ["response"] ??
            "Réponse",
        hintStyle: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 13.sp,
          color: Theme.of(context).brightness == Brightness.light
              ? AppConst.text
              : Colors.white,
        ),
        border: Theme.of(context).brightness == Brightness.dark
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide:
                    const BorderSide(width: 2, color: Color(0xffE3E3E3)),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide.none,
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(31.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF4E4E4E).withOpacity(0.20)
            : AppConst.inactiveInd.withOpacity(0.62),
      ),
    );
  }
}
