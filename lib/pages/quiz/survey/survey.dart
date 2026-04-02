import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_quiz/repo_quiz.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/quiz/contentlocked.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/GridView/Multiplegrid.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/GridView/MyGridView.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/ListView/MultipleList.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/ListView/MyListView.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/MyAlphanumericInputWidget.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/MyNumberInputWidget.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/MyPhotoInputWidget.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/MyTextAreaInputWidget.dart';
import 'package:usmile/pages/quiz/survey/type_of_survey/MyTextInputWidget.dart';

class SurveyWidget extends StatefulWidget {
  final int index;
  final int? SurveyWidgets;
  final int? quesid;
  final String? surveyName;

  const SurveyWidget(
      {Key? key,
      required this.index,
      this.SurveyWidgets,
      this.quesid,
      this.surveyName})
      : super(key: key);

  @override
  State<SurveyWidget> createState() => _SurveyWidgetState();
}

class _SurveyWidgetState extends State<SurveyWidget> {
  final QuizRepository quizController = Get.put(QuizRepository());
  bool _mounted = false;

  @override
  void initState() {
    super.initState();
    _mounted = true;
    quizController.fetchQuizSlides(widget.SurveyWidgets!, widget.quesid!);
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Obx(() {
          if (quizController.quizSlides.isEmpty) {
            return Center(
              child: LoadingAnimationWidget.inkDrop(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : AppConst.text,
                size: 35,
              ),
            );
          } else {
            return FutureBuilder(
              future: Future.delayed(Duration(seconds: 1)),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 400.h),
                        child: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (_mounted) {
                      setState(() {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => response(
                              context,
                              widget.index,
                              quizController.quizSlides[0].slide!.type!.name!,
                              quizController.quizSlides[0].slide!.dataType ==
                                      null
                                  ? ""
                                  : quizController
                                      .quizSlides[0].slide!.dataType!,
                              quizController.quizSlides[0],
                              widget.SurveyWidgets,
                              widget.surveyName,
                            ),
                          ),
                        );
                      });
                    }
                  });
                  return Container();
                }
              },
            );
          }
        }),
      ),
    );
  }

  Widget response(
    BuildContext context,
    int index,
    String responseType,
    String? datatype,
    Slides quizSlid,
    int? surveyWidgets,
    String? surveyName,
  ) {
    Widget widget;

    switch (responseType) {
      case "Réponse texte":
        widget = MyTextInputWidget(
          index: index,
          predefinedAnswers: quizSlid,
          surveyWidgets: surveyWidgets,
          surveyName: surveyName,
        );
        break;
      case "Réponse text-area":
        widget = MyTextAreaInputWidget(
            index: index,
            predefinedAnswers: quizSlid,
            surveyWidgets: surveyWidgets,
            surveyName: surveyName);
        break;
      case "Réponse numérique":
        widget = MyNumberInputWidget(
            index: index,
            predefinedAnswers: quizSlid,
            surveyWidgets: surveyWidgets,
            surveyName: surveyName);
        break;
      case "Réponse alphanumérique":
        widget = MyAlphanumericInputWidget(
            index: index,
            predefinedAnswers: quizSlid,
            surveyWidgets: surveyWidgets,
            surveyName: surveyName);
        break;
      case "Réponse photo ou image":
        widget = MyPhotoInputWidget(
            index: index,
            predefinedAnswers: quizSlid,
            surveyWidgets: surveyWidgets,
            surveyName: surveyName);
        break;
      case "Réponse choix multiples":
        widget = datatype == "text"
            ? MyListViewMultiple(
                index: index,
                predefinedAnswers: quizSlid,
                surveyWidgets: surveyWidgets,
                surveyName: surveyName)
            : MyGridViewMultiple(
                index: index,
                predefinedAnswers: quizSlid,
                surveyWidgets: surveyWidgets,
                surveyName: surveyName);
        break;

      case "Réponse choix unique":
        widget = datatype == "text"
            ? MyListView(
                index: index,
                predefinedAnswers: quizSlid,
                surveyWidgets: surveyWidgets,
                surveyName: surveyName)
            : MyGridView(
                index: index,
                predefinedAnswers: quizSlid,
                surveyWidgets: surveyWidgets,
                surveyName: surveyName);
        break;

      default:
        widget = ContentLockedScreen();
        break;
    }
    return widget;
  }
}
