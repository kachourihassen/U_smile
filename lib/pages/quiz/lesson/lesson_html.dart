// ignore_for_file: unnecessary_null_comparison

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_quiz/repo_lesson.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/pages/quiz/lesson/lesson_html_next.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:usmile/widgets/button_widget.dart';

class LessonWidget extends StatefulWidget {
  final int index;
  final Content lessonid;
  final String lessonName;
  LessonWidget(
      {Key? key,
      required this.lessonid,
      required this.index,
      required this.lessonName})
      : super(key: key);

  @override
  State<LessonWidget> createState() => _LessonWidgetState();
}

class _LessonWidgetState extends State<LessonWidget> {
  final QuizLessonRepository quizController = Get.put(QuizLessonRepository());
  late int currentLocal = 1;
  final TranslationController _translationController =
      Get.put(TranslationController());
  bool _isLoading = true; // Track loading state

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _loadLessonData();
  }

  // Method to load lesson data
  void _loadLessonData() async {
    await quizController.fetchQuizLesson(widget.lessonid.lesson!.id);
    _loadCurrentLocal();
    setState(() {
      _isLoading = false; // Data loaded, set loading state to false
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      // add the scaffold here with the right background color
      return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          body: Center(
            child: LoadingAnimationWidget.inkDrop(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : AppConst.text,
              size: 35,
            ),
          ));
    } else {
      return _buildLessonWidget();
    }
  }

  Widget _buildLessonWidget() {
    String gradiantStartWhite =
        quizController.quizLesson[0].course!.gradiantStartWhite.toString();
    gradiantStartWhite = gradiantStartWhite.replaceFirst("#", "0xFF");
    int gradiant_start_white = int.parse(gradiantStartWhite);

    String gradiantEndWhite =
        quizController.quizLesson[0].course!.gradiantEndWhite.toString();
    gradiantEndWhite = gradiantEndWhite.replaceFirst("#", "0xFF");
    int gradiant_end_white = int.parse(gradiantEndWhite);

    String gradiantStartBlack =
        quizController.quizLesson[0].course!.gradiantStartBlack.toString();
    gradiantStartBlack = gradiantStartBlack.replaceFirst("#", "0xFF");
    int gradiant_start_black = int.parse(gradiantStartBlack);

    String gradiantEndBlack =
        quizController.quizLesson[0].course!.gradiantEndBlack.toString();
    gradiantEndBlack = gradiantEndBlack.replaceFirst("#", "0xFF");
    int gradiant_end_black = int.parse(gradiantEndBlack);

    return WillPopScope(
      onWillPop: () async => false,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: (gradiant_start_black != null && gradiant_end_black != null)
                ? [
                    Color(gradiant_start_black),
                    Color(gradiant_end_black),
                  ]
                : (gradiant_start_white != null && gradiant_end_white != null)
                    ? [
                        Color(gradiant_start_white),
                        Color(gradiant_end_white),
                      ]
                    : [Colors.blue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.lessonName,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                    ),
              ),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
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
          body: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(
                    () {
                      if (quizController.quizLesson.isNotEmpty) {
                        String body = quizController
                                .quizLesson[0]
                                .course
                                ?.translation!
                                .data!
                                .body![currentLocal]
                                .value ??
                            '';
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(28.0),
                              child: HtmlWidget(
                                body,
                                textStyle: TextStyle(
                                    fontSize: 18,
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : Colors.black),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.width * .12,
                                  vertical:
                                      MediaQuery.of(context).size.height * .02),
                              child: Button_swipe(
                                action: () {
                                  QuizLessonRepository()
                                      .LessonResponse(
                                    course_id: quizController
                                            .quizLesson[0].course?.id ??
                                        0,
                                  )
                                      .then((value) {
                                    if (value.length == 10) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => surveysuccess(
                                              index: widget.index),
                                        ),
                                      );
                                    } else {
                                      Map<String, dynamic> data =
                                          json.decode(value);
                                      var isid = data["id"];

                                      Navigator.pushReplacement(
                                        context,
                                        isid.runtimeType == int
                                            ? MaterialPageRoute(
                                                builder: (context) =>
                                                    LessonNextWidget(
                                                  lessonName: widget.lessonName,
                                                  index: widget.index,
                                                  lessonid: quizController
                                                      .quizLesson[0]
                                                      .course!
                                                      .id!,
                                                ),
                                              )
                                            : MaterialPageRoute(
                                                builder: (context) =>
                                                    surveysuccess(
                                                        index: widget.index),
                                              ),
                                      );
                                    }
                                  });
                                },
                                title:
                                    _translationController.translations["pages"]
                                        ["exchange"]['next_step'],
                              ),
                            ),
                          ],
                        );
                      } else {
                        return Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
